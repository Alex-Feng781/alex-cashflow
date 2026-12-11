import 'package:test/test.dart';
import 'package:alex_cashflow/core/app_defaults.dart';

void main() {
  group('AppDefaults · 用户配置初值', () {
    test('金额全部是整数分，花呗可用额度与用户口径一致', () {
      // 对外分发版的日上限是 100 元；本人机器上是 55 元，改在库里，不改代码。
      expect(AppDefaults.dayUpperCents, 10000);
      expect(AppDefaults.monthlyBudgetCents, 200000);
      expect(AppDefaults.huabeiCreditLimitCents, 40000);
      expect(AppDefaults.huabeiOpeningUsedCents, 7246);
      expect(AppDefaults.huabeiAvailableCents, 32754);
      expect(AppDefaults.huabeiRepaymentDay, 8);
      expect(AppDefaults.huabeiSnapshotDate, '2026-11-09');
    });

    test('日下限 20 元已启用；日阈值与月预算独立；钱包额度不联动', () {
      expect(AppDefaults.dayLowerCents, 2000,
          reason: '2026-11-10 用户确认每日下限 20 元，低于仅标蓝');
      expect(AppDefaults.walletQuotaLinkedToBudget, isFalse);
      final walletTotal = AppDefaults.wallets.fold<int>(
          0, (sum, w) => sum + (w.monthlyQuotaCents ?? 0));
      expect(walletTotal, 250000);
      expect(walletTotal, isNot(AppDefaults.monthlyBudgetCents),
          reason: '2500 > 2000 是用户有意设定，不做求和校验');
    });

    test('花呗周期 = 每月 1 号到 30 号，次月 8 号还款', () {
      expect(AppDefaults.huabeiCycleStartDay, 1);
      expect(AppDefaults.huabeiCycleEndDay, 30);
      expect(AppDefaults.huabeiRepaymentDay, 8);

      final nov = HuabeiCycle.of(DateTime(2026, 11, 15));
      expect(nov.id, '2026-11');
      expect(nov.start, DateTime(2026, 11, 1));
      expect(nov.end, DateTime(2026, 11, 30, 23, 59, 59, 999));
      expect(nov.repaymentDate, DateTime(2026, 12, 8));

      // 12 月周期的还款日要跨年
      expect(HuabeiCycle.of(DateTime(2026, 12, 30)).repaymentDate,
          DateTime(2027, 1, 8));

      // 2 月没有 30 号，取月末，不能越界进位到 3 月
      final feb = HuabeiCycle.of(DateTime(2027, 2, 10));
      expect(feb.end, DateTime(2027, 2, 28, 23, 59, 59, 999));
    });

    test('31 号边界：默认顺延下期，可切换为并入本期', () {
      expect(AppDefaults.huabeiLastDayPolicy,
          HuabeiLastDayPolicy.nextCycle);
      expect(HuabeiCycle.of(DateTime(2026, 10, 31)).id, '2026-11',
          reason: '按用户字面口径 1~30 号，31 号归下个周期');
      expect(
        HuabeiCycle.of(
          DateTime(2026, 10, 31),
          policy: HuabeiLastDayPolicy.extendCurrent,
        ).id,
        '2026-10',
      );
      expect(HuabeiCycle.of(DateTime(2026, 12, 31)).id, '2027-01');
      expect(HuabeiCycle.of(DateTime(2026, 11, 30)).id, '2026-11');
    });

    test('数据源范围启用支付宝 + 微信，银行流水仍不接', () {
      expect(AppDefaults.sourceScope, BillSourceScope.multiSource);
      expect(AppDefaults.enabledSources, ['alipay', 'wechat']);
      expect(AppDefaults.retiredSources, ['bank']);
      // 跨渠道去重针对「银行流水 vs 支付账单」，既然不要银行流水就保持关闭；
      // 支付宝与微信单号空间独立，不会互相误删。
      expect(AppDefaults.crossChannelDedupEnabled, isFalse);
    });

    test('四个钱包 / 目标留空 / 期初余额全为 0', () {
      expect(AppDefaults.wallets.map((w) => w.name).toList(),
          ['饮食', '购物', '旅游', '恋爱']);
      expect(AppDefaults.wallets[0].monthlyQuotaCents, 150000);
      expect(AppDefaults.wallets[1].monthlyQuotaCents, 100000);
      expect(AppDefaults.wallets[2].monthlyQuotaCents, isNull);
      expect(AppDefaults.wallets[3].monthlyQuotaCents, isNull);

      expect(AppDefaults.xiaohebaoOpeningCents, 0);
      expect(AppDefaults.goalOpeningSavedCents, 0);
      // 对外分发版不预置目标：首启为空，用户自己加。
      expect(AppDefaults.goals, isEmpty);
    });

    test('seedRows 覆盖七张配置表，且不引入浮点金额', () {
      final rows = AppDefaults.seedRows();
      expect(rows.keys, containsAll(<String>[
        'data_source_scope',
        'day_thresholds',
        'monthly_budgets',
        'accounts',
        'opening_balances',
        'wallets',
        'goals',
      ]));
      expect(rows['day_thresholds']!.first['lower_cents'], 2000);
      expect(rows['data_source_scope']!.first['scope'], 'multiSource');
      expect(rows['data_source_scope']!.first['enabled_sources'],
          'alipay,wechat');
      expect(rows['data_source_scope']!.first['cross_channel_dedup'], 0);
      expect(rows['accounts']!.first['credit_limit_cents'], 40000);
      expect(rows['accounts']!.first['cycle_end_day'], 30);
      expect(rows['accounts']!.first['type'], 'liability');
      expect(rows['opening_balances']!.first['balance_cents'], 0);
      expect(rows['wallets']!.length, 4);
      expect(rows['goals'], isEmpty);
      for (final table in rows.values) {
        for (final row in table) {
          for (final value in row.values) {
            expect(value is double, isFalse, reason: '金额不得出现 double');
          }
        }
      }
    });

    test('impeccable 设计上下文三项齐备', () {
      expect(AppDefaults.persona, '大学生本人');
      expect(AppDefaults.scenario, '日常');
      expect(AppDefaults.topTasks.length, 3);
      expect(AppDefaults.topTasks.first, '看每一笔账单');
      expect(AppDefaults.uiTone, '积极向上 + 简约');
    });
  });
}
