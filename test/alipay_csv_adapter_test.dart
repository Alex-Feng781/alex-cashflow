import 'package:test/test.dart';
import 'package:alex_cashflow/data/models/models.dart';
import 'package:alex_cashflow/data/importers/alipay_adapter.dart';
import 'package:alex_cashflow/data/importers/types.dart';

/// 对账版 CSV 的 13 列结构（合成数据，不含任何真实交易）。
/// 真实文件说明区 23 行、表头第 24 行、末列为空；解码由平台层负责，
/// adapter 只接收已解码的二维表，因此这里直接构造 InMemoryTable。
List<List<Object?>> buildCsvTable() {
  final rows = <List<Object?>>[
    for (var i = 1; i <= 23; i++) <Object?>['说明行 $i'],
    const <Object?>[
      '交易时间', '交易分类', '交易对方', '对方账号', '商品说明', '收/支',
      '金额', '收/付款方式', '交易状态', '交易订单号', '商家订单号', '备注', '',
    ],
    // 花呗消费
    <Object?>['2026-11-07 22:27:49', '交通出行', '示例打车', 'a***@example.com',
      '打车订单', '支出', '49.46', '花呗', '交易成功', 'T0001', 'M0001', '', ''],
    // 混合支付：不拆两笔，且要识别卡尾号
    <Object?>['2026-11-05 12:00:00', '日用百货', '示例商店', 'b***@example.com',
      '混合支付商品', '支出', '33.80', '建设银行储蓄卡(1154)&花呗', '交易成功',
      'T0002', 'M0002', '', ''],
    // 花呗主动还款：不计支出
    <Object?>['2026-11-02 09:00:00', '信用借还', '花呗', '/',
      '花呗主动还款-2026年11月账单', '不计收支', '311.00', '', '还款成功',
      'T0003', '', '', ''],
    // 小荷包转出：平台误标收入，必须覆写为 transfer
    <Object?>['2026-10-05 16:27:26', '账户存取', '示例小荷包', '/',
      '支付宝小荷包-转出到余额', '收入', '600.00', '账户余额', '交易成功',
      'T0004', '', '', ''],
    // 退款
    <Object?>['2026-09-22 12:00:00', '退款', '示例外卖', '/',
      '退款-示例外卖订单', '不计收支', '24.50', '', '退款成功',
      'T0005', '', '', ''],
    // 提现
    <Object?>['2026-10-05 15:00:00', '账户存取', '示例银行', '/',
      '提现-实时提现', '不计收支', '600.00', '余额', '交易成功',
      'T0006', '', '', ''],
    // 话费充值：真实支出，不能被「充值」关键词误判为内部划转
    <Object?>['2026-09-10 10:00:00', '充值缴费', '示例运营商', '/',
      '为188****9978用户办理话费充值', '支出', '50.00', '余额', '交易成功',
      'T0007', '', '', ''],
  ];
  return rows;
}

void main() {
  group('AlipayTableAdapter · 对账版 CSV', () {
    late ParseResult result;

    setUp(() {
      final table = InMemoryTable(buildCsvTable());
      result = AlipayTableAdapter().parse(table, fileName: '支付宝交易明细.csv');
    });

    test('跳过 23 行说明区，解析 7 笔明细', () {
      expect(result.stats['headerRow'], 24);
      expect(result.records.length, 7);
      expect(result.warnings, isEmpty);
    });

    test('13 列按列名映射，金额转整分、时间正确', () {
      final first = result.records[0];
      expect(first.sourceTxnId, 'T0001');
      expect(first.merchantOrderId, 'M0001');
      expect(first.amountCents, 4946);
      expect(first.occurredAt, DateTime(2026, 11, 7, 22, 27, 49));
      expect(first.merchant, '示例打车');
      expect(first.rawType, '交通出行');
      expect(first.status, '交易成功');
      expect(first.isHuabei, isTrue);
    });

    test('混合支付记 1 笔支出并提取卡尾号', () {
      final mixed = result.records[1];
      expect(mixed.amountCents, 3380);
      expect(mixed.cardTail, '1154');
      expect(mixed.isHuabei, isTrue);
      expect(mixed.direction, Direction.expense);
    });

    test('业务口径覆写：还款 / 小荷包 / 退款 / 提现', () {
      expect(result.records[2].direction, Direction.repayment);
      expect(result.records[3].direction, Direction.transfer,
          reason: '平台标为收入，实为内部划转');
      expect(result.records[4].direction, Direction.refund);
      expect(result.records[5].direction, Direction.transfer);
    });

    test('话费充值是真实支出，不是内部划转（回归）', () {
      expect(result.records[6].direction, Direction.expense);
      expect(result.records[6].amountCents, 5000);
    });

    test('canHandle 靠文件名与表头双重识别', () {
      final table = InMemoryTable(buildCsvTable());
      expect(AlipayTableAdapter().canHandle('支付宝交易明细.csv', table), isTrue);
      expect(AlipayTableAdapter().canHandle('unknown.csv', table), isTrue);
      expect(
        AlipayTableAdapter().canHandle(
          'unknown.csv',
          InMemoryTable(<List<Object?>>[
            <Object?>['随便一列'],
          ]),
        ),
        isFalse,
      );
    });
  });
}
