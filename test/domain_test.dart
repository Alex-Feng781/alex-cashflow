import 'package:alex_cashflow/core/app_defaults.dart';
import 'package:alex_cashflow/data/importers/importer.dart';
import 'package:alex_cashflow/data/models/models.dart';
import 'package:alex_cashflow/data/seed/csv_table.dart';
import 'package:alex_cashflow/data/seed/seed_loader.dart';
import 'package:alex_cashflow/domain/category_rules.dart';
import 'package:alex_cashflow/domain/day_threshold.dart';
import 'package:alex_cashflow/domain/ledger_entry.dart';
import 'package:alex_cashflow/domain/month_budget.dart';
import 'package:alex_cashflow/domain/search.dart';
import 'package:alex_cashflow/domain/stats.dart';
import 'package:test/test.dart';

LedgerEntry entry({
  int id = 1,
  String day = '2026-11-03',
  Direction dir = Direction.expense,
  int cents = 1000,
  String merchant = '食堂',
  String desc = '午餐',
  String wallet = 'food',
  String cat = '餐饮美食',
  bool excluded = false,
  bool huabei = false,
  String? note,
}) =>
    LedgerEntry(
      id: id,
      sourceTxnId: 'T$id',
      occurredAt: dateFromKey(day),
      direction: dir,
      amountCents: cents,
      merchant: merchant,
      productDesc: desc,
      isHuabei: huabei,
      walletId: wallet,
      categoryName: cat,
      excludedFromBaseline: excluded,
      note: note,
    );

void main() {
  group('CSV 解析 · 说明区与字段转义', () {
    test('普通行 / CRLF / 说明区单行都保留', () {
      final rows = parseCsvRows('-----\r\n导出信息：\r\na,b,c\r\n1,2,3\r\n');
      expect(rows[0], ['-----']);
      expect(rows[1], ['导出信息：']);
      expect(rows[2], ['a', 'b', 'c']);
      expect(rows[3], ['1', '2', '3']);
    });

    test('双引号包裹的逗号与转义引号', () {
      final rows = parseCsvRows('a,b\n"南京地铁(元通,鱼嘴)",2\n"说""你好""",3\n');
      expect(rows[1][0], '南京地铁(元通,鱼嘴)');
      expect(rows[2][0], '说"你好"');
    });

    test('行尾空列不丢（支付宝 13 列末列为空）', () {
      final rows = parseCsvRows('a,b,\n1,2,\n');
      expect(rows[1], ['1', '2', '']);
    });
  });

  group('种子导入链路 · 与阶段 1 同一套口径', () {
    const header = '交易时间,交易分类,交易对方,对方账号,商品说明,收/支,金额,'
        '收/付款方式,交易状态,交易订单号,商家订单号,备注,';
    const csv = '导出信息：\n'
        '$header\n'
        '2026-11-07 22:27:49,交通出行,高德打车,a***,打车订单,支出,49.46,花呗,交易成功,T1,M1,,\n'
        '2026-11-06 12:00:00,充值缴费,运营商,a***,话费充值,支出,50.00,余额,交易成功,T2,M2,,\n'
        '2026-11-05 12:00:00,账户存取,小荷包,a***,小荷包转出到余额,收入,600.00,余额,交易成功,T3,M3,,\n';

    test('支付宝表头能嗅探，3 笔全解析', () {
      final bundle = loadSeedFromText(csv);
      expect(bundle.total, 3);
      expect(bundle.report.perSource, {'alipay': 3});
      expect(bundle.report.dedup.duplicateCount, 0);
    });

    test('话费充值是真实支出；小荷包转出覆写为 transfer', () {
      final bundle = loadSeedFromText(csv);
      final byId = {for (final r in bundle.records) r.sourceTxnId: r};
      expect(byId['T2']!.direction, Direction.expense);
      expect(byId['T3']!.direction, Direction.transfer);
      expect(bundle.report.expenseCents, 9946);
    });

    test('重复导入同一份文件同渠道幂等生效', () {
      final table = CsvTable.decode(csv);
      final single = BillImporter().importTable(table, fileName: 'alipay.csv');
      final doubled = BillImporter().importTables([
        (name: 'alipay_a.csv', table: table),
        (name: 'alipay_b.csv', table: table),
      ]);
      expect(single.total, 3);
      expect(doubled.total, single.total);
      expect(doubled.dedup.duplicateCount, 3);
    });
  });

  group('第 5 点 · 日阈值标色', () {
    // 显式给阈值：标色规则和「配置初值是多少」是两件事，
    // 别让默认值一改就把规则测试带崩。
    const engine = DayThresholdEngine(upperCents: 5500, lowerCents: 2000);

    test('fromDefaults 取的就是配置初值', () {
      final d = DayThresholdEngine.fromDefaults();
      expect(d.upperCents, AppDefaults.dayUpperCents);
      expect(d.lowerCents, AppDefaults.dayLowerCents);
    });

    test('超上限红 / 低于下限蓝 / 等于边界不标 / 无支出不标', () {
      expect(engine.mark(5501), DayMark.red);
      expect(engine.mark(5500), DayMark.none);
      expect(engine.mark(1999), DayMark.blue);
      expect(engine.mark(2000), DayMark.none);
      expect(engine.mark(0), DayMark.none);
      expect(engine.mark(-500), DayMark.none);
    });

    test('关闭下限时不再有蓝色', () {
      const noLower = DayThresholdEngine(upperCents: 5500, lowerCents: null);
      expect(noLower.mark(100), DayMark.none);
    });

    test('连续 3 天红只提醒一次，中断后重新计数', () {
      const p = RedAlertPlanner();
      List<({String day, DayMark mark})> seq(List<String> marks) => [
            for (var i = 0; i < marks.length; i++)
              (
                day: '2026-11-${(i + 1).toString().padLeft(2, '0')}',
                mark: switch (marks[i]) {
                  'R' => DayMark.red,
                  'B' => DayMark.blue,
                  _ => DayMark.none,
                }
              ),
          ];
      expect(p.plan(seq(['R', 'R'])), isEmpty);
      expect(p.plan(seq(['R', 'R', 'R', 'R'])), ['2026-11-03']);
      expect(p.plan(seq(['R', 'R', 'B', 'R', 'R', 'R'])), ['2026-11-06']);
    });
  });

  group('第 7 点 · 月预算（与日阈值独立）', () {
    test('剩余预算 = 预算 − 本月净支出；日均按剩余天数', () {
      const e = MonthBudgetEngine();
      final v = e.view(
        month: '2026-11',
        spentCents: 50000,
        today: DateTime(2026, 11, 10),
      );
      expect(v.budgetCents, 200000);
      expect(v.remainingCents, 150000);
      expect(v.daysLeft, 21); // 11/10 ~ 11/30
      expect(v.dailyAvailableCents, 150000 ~/ 21);
    });

    test('超支时剩余为负、日均归零，但不改变任何日历标色', () {
      const e = MonthBudgetEngine();
      final v = e.view(
        month: '2026-11',
        spentCents: 230000,
        today: DateTime(2026, 11, 10),
      );
      expect(v.overspent, isTrue);
      expect(v.remainingCents, -30000);
      expect(v.dailyAvailableCents, 0);
      // 月预算再怎么超，当天只花 10 元仍只是「低于下限 → 蓝」。
      expect(DayThresholdEngine.fromDefaults().mark(1000), DayMark.blue);
    });

    test('历史月按整月天数均摊', () {
      final v = const MonthBudgetEngine().view(
        month: '2026-09',
        spentCents: 0,
        today: DateTime(2026, 11, 10),
      );
      expect(v.daysLeft, 30);
      expect(v.isCurrentMonth, isFalse);
    });
  });

  group('统计口径 · 结余 / 异常值 / 图表', () {
    test('净支出 = 支出 − 退款；累计净结余 = 收入 − 净支出', () {
      final rows = [
        entry(id: 1, cents: 3000),
        entry(id: 2, cents: 5000, dir: Direction.income, merchant: '兼职'),
        entry(id: 3, cents: 1000, dir: Direction.refund),
        entry(id: 4, cents: 9999, dir: Direction.transfer),
        entry(id: 5, cents: 8888, dir: Direction.repayment),
      ];
      expect(LedgerStats.netExpenseCents(rows), 2000);
      expect(LedgerStats.incomeCents(rows), 5000);
      expect(LedgerStats.cumulativeNetCents(rows), 3000);
    });

    test('第 8 点：异常账目仍在流水里，但被剔除统计基线', () {
      final rows = [
        entry(id: 1, cents: 1000),
        entry(id: 2, cents: 999900, excluded: true, merchant: '异常大额'),
      ];
      expect(rows.length, 2);
      expect(LedgerStats.netExpenseCents(rows), 1000);
      final agg = LedgerStats.dailyAgg(rows);
      expect(agg['2026-11-03']!.count, 2); // 流水仍完整
      expect(agg['2026-11-03']!.expenseCents, 1000);
      expect(agg['2026-11-03']!.mark, DayMark.blue);
    });

    test('日聚合按净支出标色：退款把当日从红拉回', () {
      final rows = [
        entry(id: 1, cents: 6000),
        entry(id: 2, cents: 2000, dir: Direction.refund),
      ];
      final agg = LedgerStats.dailyAgg(rows);
      expect(agg['2026-11-03']!.netExpenseCents, 4000);
      expect(agg['2026-11-03']!.mark, DayMark.none);
    });

    test('钱包与分类切片按净支出降序，零额不入图', () {
      final rows = [
        entry(id: 1, cents: 3000, wallet: 'food', cat: '餐饮美食'),
        entry(id: 2, cents: 8000, wallet: 'shopping', cat: '日用百货'),
        entry(id: 3, cents: 1000, wallet: 'food', cat: '餐饮美食'),
        entry(id: 4, cents: 1000, wallet: 'food', cat: '餐饮美食',
            dir: Direction.refund),
      ];
      final w = LedgerStats.walletSlices(rows, month: '2026-11');
      expect(w.first.walletId, 'shopping');
      expect(w.first.cents, 8000);
      expect(LedgerStats.categorySlices(rows, walletId: 'food').first.cents,
          3000);
    });

    test('月柱含空月；季柱跨年不串位', () {
      final rows = [
        entry(id: 1, day: '2026-09-05', cents: 1000),
        entry(id: 2, day: '2027-01-05', cents: 2000),
      ];
      final m = LedgerStats.monthlyBars(
        rows,
        anchor: DateTime(2026, 11, 1),
        count: 6,
      );
      expect(m.length, 6);
      expect(m.first.key, '2026-06');
      expect(m.last.key, '2026-11');
      expect(m[3].expenseCents, 1000); // 2026-09

      final q = LedgerStats.quarterlyBars(
        rows,
        anchor: DateTime(2027, 2, 1),
        count: 4,
      );
      expect(q.map((e) => e.key),
          ['2026-Q2', '2026-Q3', '2026-Q4', '2027-Q1']);
      expect(q.last.expenseCents, 2000);
    });
  });

  group('分类归属与配置一致性', () {
    test('钱包额度只读 AppDefaults，不另写一份数字', () {
      final w = CategoryRules.wallets;
      expect(w.length, 4);
      expect(w.first.monthlyQuotaCents, AppDefaults.wallets.first.monthlyQuotaCents);
      expect(w[2].monthlyQuotaCents, isNull);
      expect(w[3].monthlyQuotaCents, isNull);
    });

    test('原生交易分类映射到钱包，未知类型进 other 兜底', () {
      expect(CategoryRules.walletIdFor(rawType: '餐饮美食', merchant: '', productDesc: ''), 'food');
      expect(CategoryRules.walletIdFor(rawType: '日用百货', merchant: '', productDesc: ''), 'shopping');
      expect(CategoryRules.walletIdFor(rawType: '信用借还', merchant: '', productDesc: ''), CategoryRules.other);
      expect(CategoryRules.labelFor(null, '南京地铁', ''), '交通出行');
    });

    test('日常交通不计入旅游信封；真正的旅游类仍归 travel', () {
      // 全量样本里交通出行有 40 笔（占支出 30%），若误归 travel 会
      // 让「旅游」虚拟信封的占比虚高，属于口径错误。
      expect(
        CategoryRules.walletIdFor(
          rawType: '交通出行',
          merchant: '南京地铁运营有限责任公司',
          productDesc: '乘车码',
        ),
        CategoryRules.other,
      );
      expect(
        CategoryRules.walletIdFor(
          rawType: '交通出行',
          merchant: '高德打车',
          productDesc: '快车',
        ),
        CategoryRules.other,
      );
      expect(CategoryRules.walletIdFor(rawType: '酒店旅行', merchant: '', productDesc: ''), 'travel');
      expect(CategoryRules.walletIdFor(rawType: '文化休闲', merchant: '', productDesc: ''), 'travel');
    });
  });

  group('第 10 点 · 搜索', () {
    final rows = [
      entry(id: 1, merchant: '高德打车', cents: 4946, wallet: 'travel',
          cat: '交通出行', huabei: true),
      entry(id: 2, merchant: '食堂', cents: 1200, note: '和同学'),
      entry(id: 3, merchant: '运营商', cents: 5000, cat: '充值缴费',
          wallet: 'other'),
    ];

    test('按商户 / 备注 / 金额 / 日期子串命中', () {
      expect(const TxnQuery(text: '高德').apply(rows).length, 1);
      expect(const TxnQuery(text: '同学').apply(rows).length, 1);
      expect(const TxnQuery(text: '49.46').apply(rows).length, 1);
      expect(const TxnQuery(text: '2026-11-03').apply(rows).length, 3);
      expect(const TxnQuery(text: '不存在').apply(rows), isEmpty);
    });

    test('钱包 / 花呗 / 方向 / 月份筛选可叠加', () {
      expect(const TxnQuery(walletId: 'travel').apply(rows).length, 1);
      expect(const TxnQuery(onlyHuabei: true).apply(rows).length, 1);
      expect(const TxnQuery(month: '2026-10').apply(rows), isEmpty);
      expect(
        const TxnQuery(text: '打车', walletId: 'travel', onlyHuabei: true)
            .apply(rows)
            .length,
        1,
      );
    });
  });
}
