import 'package:test/test.dart';
import 'package:alex_cashflow/core/app_defaults.dart';
import 'package:alex_cashflow/data/importers/alipay_adapter.dart';
import 'package:alex_cashflow/data/importers/bank_adapter.dart';
import 'package:alex_cashflow/data/importers/dedup.dart';
import 'package:alex_cashflow/data/importers/importer.dart';
import 'package:alex_cashflow/data/importers/types.dart';
import 'package:alex_cashflow/data/importers/wechat_adapter.dart';
import 'package:alex_cashflow/data/models/models.dart';

/// 合成数据，不含任何真实交易。
InMemoryTable alipayTable() => InMemoryTable(<List<Object?>>[
      const <Object?>['说明行'],
      const <Object?>[
        '交易时间', '交易分类', '交易对方', '商品说明', '收/支', '金额',
        '收/付款方式', '交易状态', '交易订单号', '商家订单号', '备注', '',
      ],
      <Object?>['2026-11-10 12:00:00', '餐饮美食', '示例食堂', '午饭', '支出',
        '22.30', '花呗', '交易成功', 'T0001', 'M0001', '', ''],
    ]);

const wxHeader = <Object?>[
  '交易时间', '交易类型', '交易对方', '商品', '收/支', '金额(元)',
  '支付方式', '当前状态', '交易单号', '商户单号', '备注',
];

InMemoryTable wechatTable({List<List<Object?>>? rows}) =>
    InMemoryTable(<List<Object?>>[
      const <Object?>['微信支付账单明细'],
      wxHeader,
      ...?rows,
      <Object?>['2026-11-10 12:00:00', '商户消费', '示例食堂', '', '支出',
        22.30, '零钱', '支付成功', 'W0001', '', '/'],
    ]);

RawRecord rec(Source s, String id, int cents, DateTime t,
        {String? cardTail}) =>
    RawRecord(
      source: s,
      sourceTxnId: id,
      occurredAt: t,
      direction: Direction.expense,
      amountCents: cents,
      merchant: '示例食堂',
      productDesc: '午饭',
      cardTail: cardTail,
      rawLine: id,
    );

void main() {
  group('数据源范围 · 支付宝 + 微信（2026-11-10 最终口径）', () {
    test('默认编排只注册用户启用的两个渠道，银行适配器不进链路', () {
      final importer = BillImporter();
      expect(importer.scope, BillSourceScope.multiSource);
      expect(importer.adapters.map((a) => a.source),
          orderedEquals(<Source>[Source.wechat, Source.alipay]));
      expect(importer.adapters.map((a) => a.source),
          isNot(contains(Source.bank)));
      expect(importer.crossChannelEnabled, isFalse);
      expect(AppDefaults.enabledSources, ['alipay', 'wechat']);
      expect(AppDefaults.retiredSources, ['bank']);
    });

    test('两份账单一起导入，按渠道分别统计且互不干扰', () {
      final report = BillImporter().importTables([
        (name: 'alipay_bill.csv', table: alipayTable()),
        (name: 'wechat_bill.csv', table: wechatTable()),
      ]);
      expect(report.total, 2);
      expect(report.perSource, {'alipay': 1, 'wechat': 1});
      expect(report.linkedCount, 0);
      expect(report.expenseCents, 4460);
      expect(report.scope, BillSourceScope.multiSource);
    });

    test('微信 `/` 是中性交易，不计收支', () {
      final report = BillImporter().importTable(
        wechatTable(rows: <List<Object?>>[
          <Object?>['2026-11-10 13:00:00', '零钱提现', '/', '/', '/',
            30, '/', '提现已到账', 'W0002', '', '/'],
        ]),
        fileName: 'wechat_bill.csv',
      );
      final neutral = report.records
          .where((r) => r.sourceTxnId == 'W0002')
          .single;
      expect(neutral.direction, Direction.transfer);
      expect(neutral.amountCents, 3000);
    });

    test('微信退款藏在「当前状态」里，方向为 refund', () {
      final report = BillImporter().importTable(
        wechatTable(rows: <List<Object?>>[
          <Object?>['2026-11-10 14:00:00', '中铁网络-退款', '示例商户', '',
            '支出', 9, '零钱', '已退款¥9.00', 'W0003', '', '/'],
        ]),
        fileName: 'wechat_bill.csv',
      );
      expect(
          report.records
              .where((r) => r.sourceTxnId == 'W0003')
              .single
              .direction,
          Direction.refund);
    });

    test('同渠道幂等仍启用：两个渠道各自重复导入都只保留一条', () {
      final report = BillImporter().importTables([
        (name: 'alipay_bill.csv', table: alipayTable()),
        (name: 'alipay_again.csv', table: alipayTable()),
        (name: 'wechat_bill.csv', table: wechatTable()),
        (name: 'wechat_again.csv', table: wechatTable()),
      ]);
      expect(report.total, 2, reason: '同一交易单号只保留一条');
      expect(report.warnings.any((w) => w.contains('合并同渠道重复')), isTrue);
    });

    test('跨渠道去重关闭时不产生 linked；显式开启时规则仍可用', () {
      final t = DateTime(2026, 11, 10, 12);
      final rows = [
        rec(Source.alipay, 'A', 2230, t, cardTail: '1154'),
        rec(Source.bank, 'B', 2230, t.add(const Duration(days: 1)),
            cardTail: '1154'),
      ];
      expect(
          const Deduplicator()
              .run(rows, enableCrossChannel: false)
              .crossChannelCount,
          0);
      expect(
          const Deduplicator()
              .run(rows, enableCrossChannel: true)
              .crossChannelCount,
          1);
    });

    test('单源回退开关仍可用：alipayOnly 会拒绝微信账单', () {
      final single = BillImporter(scope: BillSourceScope.alipayOnly);
      expect(single.adapters.single.source, Source.alipay);
      expect(
        () => single.importTable(wechatTable(), fileName: 'unknown.csv'),
        throwsA(isA<ParseException>().having(
          (e) => e.message,
          'message',
          contains('当前只启用支付宝'),
        )),
      );
    });

    test('银行适配器代码保留，需要时可显式注册', () {
      final restored = BillImporter(adapters: [
        WechatAdapter(),
        AlipayTableAdapter(),
        BankAdapter(),
      ]);
      expect(
        restored.adapters.map((a) => a.source),
        containsAll(<Source>[Source.wechat, Source.alipay, Source.bank]),
      );
      expect(BillImporter().crossChannelEnabled, isFalse,
          reason: 'AppDefaults.crossChannelDedupEnabled 当前为 false');
    });
  });
}
