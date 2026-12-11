import 'package:alex_cashflow/core/app_defaults.dart';
import 'package:alex_cashflow/domain/category_dimension.dart';
import 'package:alex_cashflow/domain/day_threshold.dart';
import 'package:alex_cashflow/domain/month_budget.dart';
import 'package:alex_cashflow/domain/stats.dart';
import 'package:alex_cashflow/data/seed/seed_loader.dart';
import 'package:test/test.dart';

/// 对外分发的包不带账单资产，App 以「空账本」首次启动。
/// 这一组用例锁住那条路：没有账目时每一处统计都返回空，不抛异常、不除零。
void main() {
  group('空账本首启', () {
    test('没有种子资产 → 空 bundle，而不是异常', () {
      final bundle = loadSeedFromTexts(const []);
      expect(bundle.records, isEmpty);
      expect(bundle.total, 0);
      expect(bundle.perSource, isEmpty);
    });

    test('日聚合返回空表', () {
      final agg = LedgerStats.dailyAgg(
        const [],
        engine: const DayThresholdEngine(upperCents: 10000, lowerCents: 2000),
      );
      expect(agg, isEmpty);
    });

    test('月预算视图：没花钱时剩余 = 全额，进度为 0', () {
      final view = const MonthBudgetEngine(budgetCents: 200000).view(
        month: '2026-12',
        spentCents: 0,
        today: DateTime(2026, 12, 2),
      );
      expect(view.budgetCents, 200000);
      expect(view.remainingCents, 200000);
      expect(view.usedRatio, 0);
    });

    test('三层分类切片都是空表', () {
      final catalog = CategoryDimCatalog.seeded();
      for (final layer in CategoryLayer.values) {
        for (final dir in [CategoryDirection.expense, CategoryDirection.income]) {
          expect(
            LedgerStats.dimensionSlices(
              const [],
              layer: layer,
              direction: dir,
              catalog: catalog,
              month: '2026-12',
            ),
            isEmpty,
          );
        }
      }
    });

    test('空账本的目标与月预算配置仍然可读', () {
      // 目标默认留空、预算有初值——首启不会出现 0 或 null 导致的空指针。
      expect(AppDefaults.goals, isEmpty);
      expect(AppDefaults.monthlyBudgetCents, greaterThan(0));
    });
  });
}
