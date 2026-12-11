import 'package:test/test.dart';
import 'package:alex_cashflow/core/money.dart';
import 'package:alex_cashflow/data/models/models.dart';
import 'package:alex_cashflow/data/importers/normalizer.dart';
import 'package:alex_cashflow/data/importers/types.dart';
import 'package:alex_cashflow/data/importers/wechat_adapter.dart';
import 'package:alex_cashflow/data/importers/alipay_adapter.dart';
import 'package:alex_cashflow/data/importers/dedup.dart';
import 'package:alex_cashflow/data/importers/importer.dart';

void main() {
  group('Money', () {
    test('元转分全程无浮点', () {
      expect(Money.yuanToCents('22.3'), 2230);
      expect(Money.yuanToCents('¥1,234.56'), 123456);
      expect(Money.yuanToCents(4), 400);
      expect(Money.yuanToCents('-9.00'), -900);
      expect(Money.absCents('-9.00'), 900);
      expect(Money.formatYuan(2230), '22.30');
    });
  });

  group('Normalizer', () {
    test('PDF 单元格控制字符与折行还原', () {
      expect(Normalizer.clean('2026-11-07\n22:27:49', joinWithSpace: true),
          '2026-11-07 22:27:49');
      expect(Normalizer.clean('20261107230014355814213\n67041'),
          '2026110723001435581421367041');
      expect(Normalizer.clean('花呗主动还款\u0002\n2026年11月账单'),
          '花呗主动还款2026年11月账单');
      expect(Normalizer.clean('/'), '');
    });

    test('小荷包转出被平台标为收入，必须覆写为 transfer', () {
      expect(
        Normalizer.resolveDirection(
          rawDirection: '收入',
          merchant: '支付宝小荷包 (Wander pot)',
          productDesc: '支付宝小荷包-转出到余额',
          rawType: '',
          status: '',
          source: Source.alipay,
        ),
        Direction.transfer,
      );
    });

    test('花呗主动还款为 repayment，不计支出', () {
      expect(
        Normalizer.resolveDirection(
          rawDirection: '不计收支',
          merchant: '花呗',
          productDesc: '花呗主动还款2026年11月账单',
          rawType: '',
          status: '',
          source: Source.alipay,
        ),
        Direction.repayment,
      );
    });

    test('退款识别（状态与交易类型两种来源）', () {
      expect(
        Normalizer.resolveDirection(
            rawDirection: '支出',
            merchant: '中铁网络',
            productDesc: '',
            rawType: '',
            status: '已退款¥9.00',
            source: Source.wechat),
        Direction.refund,
      );
    });

    test('卡尾号与花呗识别', () {
      expect(Normalizer.cardTail('建设银行储蓄卡(1154)'), '1154');
      expect(Normalizer.isHuabei('建设银行储蓄卡(1154)&花呗', '淘宝闪购'), isTrue);
      expect(Normalizer.isHuabei('', '花呗'), isTrue);
    });

    test('表头行靠扫描定位，说明区被跳过', () {
      final table = InMemoryTable([
        ['微信支付账单明细'],
        ['共 1 笔记录'],
        ['交易时间', '交易类型', '交易对方', '商品', '收/支', '金额(元)', '支付方式',
          '当前状态', '交易单号', '商户单号', '备注'],
      ]);
      expect(Normalizer.findHeaderRow(table, WechatAdapter.requiredColumns), 2);
    });
  });

  group('Adapters（真实样本前几行）', () {
    test('微信 xlsx 结构', () {
      final table = InMemoryTable([
        ['交易时间', '交易类型', '交易对方', '商品', '收/支', '金额(元)', '支付方式',
          '当前状态', '交易单号', '商户单号', '备注'],
        [DateTime(2026, 11, 9, 17, 55, 27), '商户消费', '淘宝平台商户',
          '商户单号1317', '支出', 22.3, '零钱', '支付成功',
          '4500000570202611098193734189', '13170600726110991026978307995', '/'],
        [DateTime(2026, 11, 9, 8, 0, 0), '零钱提现', '/', '/', '/', 210.03,
          '/', '提现已到账', 'TXN-NEUTRAL-1', '/', '/'],
      ]);
      final r = WechatAdapter().parse(table, fileName: 'wechat.xlsx');
      expect(r.records.length, 2);
      expect(r.records[0].amountCents, 2230);
      expect(r.records[0].direction, Direction.expense);
      expect(r.records[1].direction, Direction.transfer,
          reason: '微信用 / 表示中性交易');
    });

    test('支付宝 PDF 表格结构（含花呗与还款）', () {
      final table = InMemoryTable([
        ['交易时间段：...'],
        ['交易类型：全部'],
        ['收/支', '交易对方', '商品说明', '收/付款方式', '金额', '交易订单号',
          '商家订单号', '交易时间'],
        ['支出', '高德打车', '高德打车订单', '花呗', '49.46',
          '2026110723001435581421367041', '0003N202611075704700018',
          '2026-11-07 22:27:49'],
        ['不计\n收支', '花呗', '花呗主动还款\u00022026年11月账单', '', '311.00',
          '2026110229020999580130987949', '', '2026-11-02 12:13:21'],
      ]);
      final r = AlipayTableAdapter().parse(table, fileName: 'alipay.json');
      expect(r.records.length, 2);
      expect(r.records[0].isHuabei, isTrue);
      expect(r.records[0].amountCents, 4946);
      expect(r.records[1].direction, Direction.repayment);
      expect(r.stats['huabei'], 2);
    });
  });

  group('去重对账', () {
    RawRecord rec(Source s, String id, int cents, DateTime t,
            {Direction d = Direction.expense, String? cardTail}) =>
        RawRecord(
          source: s,
          sourceTxnId: id,
          occurredAt: t,
          direction: d,
          amountCents: cents,
          merchant: '中国药科大学',
          productDesc: '消费',
          cardTail: cardTail,
          rawLine: id,
        );

    test('同渠道幂等', () {
      final t = DateTime(2026, 11, 9, 10);
      final result = const Deduplicator().run([
        rec(Source.wechat, 'A', 400, t),
        rec(Source.wechat, 'A', 400, t),
      ]);
      expect(result.kept.length, 1);
      expect(result.duplicateCount, 1);
    });

    test('跨渠道绑卡支付：银行侧关联，不产生第二条支出', () {
      final t = DateTime(2026, 11, 9, 10);
      final result = const Deduplicator().run([
        rec(Source.alipay, 'A', 2100, t, cardTail: '1154'),
        rec(Source.bank, 'B', 2100, t.add(const Duration(days: 1)),
            cardTail: '1154'),
      ]);
      expect(result.crossChannelCount, 1);
      expect(result.linked.single.bankSide.source, Source.bank);
    });
  });

  test('PDF 运行时导入被明确拒绝', () {
    expect(
      () => BillImporter.guardFileName('alipay.pdf'),
      throwsA(isA<UnsupportedFormatException>()),
    );
  });
}
