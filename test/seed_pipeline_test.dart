import 'package:alex_cashflow/data/models/models.dart';
import 'package:alex_cashflow/data/seed/seed_loader.dart';
import 'package:alex_cashflow/domain/ledger_entry.dart';
import 'package:alex_cashflow/domain/search.dart';
import 'package:test/test.dart';

/// 种子资产 → 适配器 → 归一化的端到端回归。
///
/// **样例全部是合成的 5 条假数据**，不含任何真实账单：真实导出被
/// `.gitignore` 排除，克隆本仓库的人拿不到，也不应该拿到。
/// 这里只保留结构（支付宝说明区 + 表头扫描、微信表头首行、两个渠道的单号空间），
/// 以及跨渠道最容易漂移的几处业务口径（`/` 中性、已退款、渠道标签、幂等）。
///
/// 支付宝资产保留脱敏后的说明区，是为了持续验证「表头靠扫描定位、不硬编码行号」。
const String syntheticAlipay = '''
------------------------------------------------------------------------------------
导出信息：
姓名：***
支付宝账户：***
起始时间：[2026-12-01 00:00:00]    终止时间：[2026-12-09 23:59:59]
导出交易类型：[全部]
导出时间：[2026-12-09 23:40:07]
共2笔记录
---------------------------------交易明细列表------------------------------------
交易时间,交易分类,交易对方,对方账号,商品说明,收/支,金额,收/付款方式,交易状态,交易订单号,商家订单号,备注,
2026-12-03 08:15:00,商户消费,示例便利店,a***,日常采购,支出,12.50,花呗,交易成功,示例单号A0001,示例商户A0001,
2026-12-05 19:40:00,转账,示例朋友,b***,朋友转账,收入,500.00,建设银行储蓄卡(8888),交易成功,示例单号A0002,示例商户A0002,
''';

/// 微信资产（`tool/export_wechat_seed.py` 的产物格式）：说明区已整段丢弃，
/// 第 1 行就是表头；`/` 在微信账单里表示空值。
const String syntheticWechat = '''
交易时间,交易类型,交易对方,商品,收/支,金额(元),支付方式,当前状态,交易单号,商户单号,备注
2026-12-04 09:30:00,商户消费,示例咖啡店,拿铁,支出,18.00,零钱,支付成功,示例单号W0001,示例商户W0001,/
2026-12-06 14:20:00,商户消费,示例书店,图书,支出,45.00,零钱,已退款(¥45.00),示例单号W0002,示例商户W0002,/
2026-12-07 10:05:00,零钱提现,示例银行,零钱提现,/,20.00,零钱,提现已到账,示例单号W0003,示例商户W0003,/
''';

SeedBundle loadBoth() => loadSeedFromTexts([
      (name: 'alipay_reconcile.csv', text: syntheticAlipay),
      (name: 'wechat_reconcile.csv', text: syntheticWechat),
    ]);

void main() {
  group('合成种子资产 · 支付宝 2 + 微信 3', () {
    test('微信资产第 1 行就是表头，说明区未混进资产', () {
      expect(syntheticWechat.trimLeft().startsWith('交易时间,交易类型,'), isTrue);
      expect(syntheticWechat.contains('导出时间'), isFalse);
      expect(syntheticWechat.contains('昵称'), isFalse);
    });

    test('支付宝说明区被跳过，表头靠扫描定位而不是写死行号', () {
      final bundle = loadSeedFromTexts([
        (name: 'alipay_reconcile.csv', text: syntheticAlipay),
      ]);
      expect(bundle.total, 2);
      expect(bundle.warnings, isEmpty, reason: '说明区不应产生解析告警');
      expect(bundle.perSource, {'alipay': 2});
    });

    test('两个渠道一起导入，共 5 笔、按渠道分别计数', () {
      final bundle = loadBoth();
      expect(bundle.total, 5);
      expect(bundle.perSource, {'alipay': 2, 'wechat': 3});
      expect(bundle.warnings, isEmpty, reason: '合成样本不应有解析告警');
      expect(bundle.report.linkedCount, 0,
          reason: '不接银行流水，两个渠道之间不产生去重关联');
    });

    test('微信方向口径：`/` 中性、已退款计入 refund、真实支出才计 expense', () {
      final bundle = loadBoth();
      final wx = bundle.records.where((r) => r.source == Source.wechat).toList();
      final byDir = <Direction, int>{for (final d in Direction.values) d: 0};
      for (final r in wx) {
        byDir[r.direction] = byDir[r.direction]! + 1;
      }
      // 与 analysis/verify_samples.py 的 Python 等价实现逐项对齐，
      // 任一侧业务口径漂移都会在这里暴露。
      expect(wx.length, 3);
      expect(byDir[Direction.expense], 1, reason: '仅「拿铁」是真实支出');
      expect(byDir[Direction.refund], 1, reason: '状态里含「已退款」的那笔');
      expect(byDir[Direction.transfer], 1, reason: '`/` 零钱提现不计收支');
      expect(byDir[Direction.income], 0);
    });

    test('支付宝方向：收入保持收入（不被误判为划转）', () {
      final bundle = loadBoth();
      final ali =
          bundle.records.where((r) => r.source == Source.alipay).toList();
      expect(ali.length, 2);
      expect(ali.where((r) => r.direction == Direction.expense).length, 1);
      expect(ali.where((r) => r.direction == Direction.income).length, 1);
      expect(ali.firstWhere((r) => r.direction == Direction.income).amountCents,
          50000);
    });

    test('两个渠道单号空间独立，不会被同渠道幂等误合并', () {
      final bundle = loadBoth();
      final keys = bundle.records.map((r) => r.idempotencyKey).toSet();
      expect(keys.length, bundle.total);
      expect(bundle.report.dedup.duplicateCount, 0);
    });

    test('重复导入两份资产仍然只有 5 笔', () {
      final twice = loadSeedFromTexts([
        (name: 'alipay_reconcile.csv', text: syntheticAlipay),
        (name: 'wechat_reconcile.csv', text: syntheticWechat),
        (name: 'alipay_again.csv', text: syntheticAlipay),
        (name: 'wechat_again.csv', text: syntheticWechat),
      ]);
      expect(twice.total, 5);
      expect(twice.report.dedup.duplicateCount, 5);
    });

    test('每笔账都带渠道·付款方式标签，不再只有花呗有标签', () {
      final bundle = loadBoth();
      final entries = LedgerEntry.fromRecords(bundle.records);
      expect(entries.every((e) => e.channelLabel.isNotEmpty), isTrue);
      expect(entries.any((e) => e.channelLabel == '支付宝·花呗'), isTrue);
      expect(entries.any((e) => e.channelLabel == '支付宝·银行卡'), isTrue);
      expect(entries.any((e) => e.channelLabel == '微信·零钱'), isTrue);
      expect(entries.where((e) => e.source == Source.wechat).length, 3);
    });

    test('搜索可按渠道筛选，且中文渠道词可全文命中', () {
      final entries = LedgerEntry.fromRecords(loadBoth().records);
      expect(const TxnQuery(source: Source.wechat).apply(entries).length, 3);
      expect(const TxnQuery(source: Source.alipay).apply(entries).length, 2);
      expect(const TxnQuery(text: '微信').apply(entries).length, 3);
      expect(const TxnQuery(text: '支付宝').apply(entries).length, 2);
    });
  });
}
