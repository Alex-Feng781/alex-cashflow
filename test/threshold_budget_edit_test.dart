import 'package:test/test.dart';

import 'package:alex_cashflow/data/models/models.dart';
import 'package:alex_cashflow/domain/day_threshold.dart';
import 'package:alex_cashflow/domain/ledger_entry.dart';
import 'package:alex_cashflow/domain/month_budget.dart';
import 'package:alex_cashflow/domain/stats.dart';

/// P3：日阈值 / 月预算可编辑后的即时重算。
/// 验证两点核心诉求：
///  1. 改日阈值后，日历标色（DayAgg.mark）随传入的 engine 立即变化；
///  2. 改月预算后，剩余预算随传入的 budgetCents 立即变化，
///     且依旧不参与任何日历标色（两套系统独立）。
void main() {
  LedgerEntry expense({
    required int id,
    required int cents,
    String day = '2026-12-10',
  }) =>
      LedgerEntry(
        id: id,
        sourceTxnId: 'manual:$id',
        occurredAt: dateFromKey(day),
        direction: Direction.expense,
        amountCents: cents,
        merchant: '支出',
        productDesc: '',
        source: Source.manual,
        walletId: 'other',
        categoryName: '',
      );

  group('日阈值可编辑 · 标色立即重算', () {
    test('同一笔支出，改上限后标色从红变无', () {
      final rows = [expense(id: 1, cents: 6000)]; // 60 元
      // 上限 55 元（用户自己那套口径）→ 60 元标红。
      final beforeAgg = LedgerStats.dailyAgg(
        rows,
        engine: const DayThresholdEngine(upperCents: 5500, lowerCents: 2000),
      );
      expect(beforeAgg['2026-12-10']!.mark, DayMark.red);

      // 用户把上限改到 80 元 → 60 元不再超限，标色变无。
      final editedAgg = LedgerStats.dailyAgg(
        rows,
        engine: const DayThresholdEngine(upperCents: 8000, lowerCents: 2000),
      );
      expect(editedAgg['2026-12-10']!.mark, DayMark.none);
    });

    test('关闭日下限后，低支出不再标蓝', () {
      final rows = [expense(id: 1, cents: 1000)]; // 10 元
      final withLower = LedgerStats.dailyAgg(
        rows,
        engine: const DayThresholdEngine(upperCents: 5500, lowerCents: 2000),
      );
      expect(withLower['2026-12-10']!.mark, DayMark.blue);

      final noLower = LedgerStats.dailyAgg(
        rows,
        engine: const DayThresholdEngine(upperCents: 5500, lowerCents: null),
      );
      expect(noLower['2026-12-10']!.mark, DayMark.none);
    });
  });

  group('月预算可编辑 · 剩余预算即时重算、不碰标色', () {
    test('改预算后剩余预算随新值变化', () {
      const defaultEngine = MonthBudgetEngine(); // 默认 2000 元
      final before = defaultEngine.view(
        month: '2026-12',
        spentCents: 100000,
        today: DateTime(2026, 12, 10),
      );
      expect(before.budgetCents, 200000);
      expect(before.remainingCents, 100000);

      // 用户把预算改到 3000 元。
      const editedEngine = MonthBudgetEngine(budgetCents: 300000);
      final after = editedEngine.view(
        month: '2026-12',
        spentCents: 100000,
        today: DateTime(2026, 12, 10),
      );
      expect(after.budgetCents, 300000);
      expect(after.remainingCents, 200000);
    });

    test('月预算再怎么改，也不影响日阈值标色', () {
      // 同一笔 60 元支出：不管月预算设 2000 还是 5000，
      // 日阈值（上限 55）判定的红标始终不变。
      final rows = [expense(id: 1, cents: 6000)];
      final agg = LedgerStats.dailyAgg(
        rows,
        engine: const DayThresholdEngine(upperCents: 5500, lowerCents: 2000),
      );
      expect(agg['2026-12-10']!.mark, DayMark.red);
      // 月预算独立运算，与标色无耦合。
      final budget = const MonthBudgetEngine(budgetCents: 500000).view(
        month: '2026-12',
        spentCents: 6000,
        today: DateTime(2026, 12, 10),
      );
      expect(budget.remainingCents, 494000);
    });
  });
}
