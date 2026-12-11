import 'package:test/test.dart';

import 'package:alex_cashflow/data/models/models.dart';
import 'package:alex_cashflow/domain/category_dimension.dart';
import 'package:alex_cashflow/domain/category_palette.dart';
import 'package:alex_cashflow/domain/ledger_entry.dart';
import 'package:alex_cashflow/domain/stats.dart';

/// 构造一个带三层分类的账本条目。
LedgerEntry dim({
  required int id,
  required Direction dir,
  required int cents,
  String day = '2026-12-05',
  String? mainId,
  String? subId,
  String? methodId,
  bool excluded = false,
}) =>
    LedgerEntry(
      id: id,
      sourceTxnId: 'T$id',
      occurredAt: dateFromKey(day),
      direction: dir,
      amountCents: cents,
      merchant: 'm',
      productDesc: 'd',
      walletId: 'other',
      categoryName: 'c',
      excludedFromBaseline: excluded,
      mainCategoryId: mainId,
      subCategoryId: subId,
      methodId: methodId,
    );

void main() {
  final catalog = CategoryDimCatalog.seeded();

  group('三层分类切片 dimensionSlices', () {
    test('支出主类别按 id 聚合净额，金额降序', () {
      final rows = [
        dim(id: 1, dir: Direction.expense, cents: 3000,
            mainId: 'main_expense_饮食'),
        dim(id: 2, dir: Direction.expense, cents: 1500,
            mainId: 'main_expense_购物'),
        dim(id: 3, dir: Direction.expense, cents: 500,
            mainId: 'main_expense_饮食'),
      ];
      final slices = LedgerStats.dimensionSlices(
        rows,
        layer: CategoryLayer.main,
        direction: CategoryDirection.expense,
        catalog: catalog,
      );
      expect(slices.map((s) => s.name).toList(), ['饮食', '购物']);
      expect(slices.first.cents, 3500);
      // 用调色板常量而不是硬编码，换肤不再连带改测试。
      expect(slices.first.colorValue, CategoryPalette.food);
    });

    test('退款冲减支出净额', () {
      final rows = [
        dim(id: 1, dir: Direction.expense, cents: 2000,
            mainId: 'main_expense_饮食'),
        dim(id: 2, dir: Direction.refund, cents: 500,
            mainId: 'main_expense_饮食'),
      ];
      final slices = LedgerStats.dimensionSlices(
        rows,
        layer: CategoryLayer.main,
        direction: CategoryDirection.expense,
        catalog: catalog,
      );
      expect(slices.single.cents, 1500);
    });

    test('该层为「无」归入「其他」桶，灰阶色', () {
      final rows = [
        dim(id: 1, dir: Direction.expense, cents: 1000, mainId: null),
        dim(id: 2, dir: Direction.expense, cents: 2000,
            mainId: 'main_expense_购物'),
      ];
      final slices = LedgerStats.dimensionSlices(
        rows,
        layer: CategoryLayer.main,
        direction: CategoryDirection.expense,
        catalog: catalog,
      );
      final other = slices.firstWhere((s) => s.isOther);
      expect(other.name, '其他');
      expect(other.cents, 1000);
      expect(other.colorValue, 0xFF9AA3AE);
    });

    test('收入按全额聚合，且不混入支出', () {
      final rows = [
        dim(id: 1, dir: Direction.income, cents: 50000,
            mainId: 'main_income_奖学金'),
        dim(id: 2, dir: Direction.income, cents: 10000,
            mainId: 'main_income_生活费'),
        dim(id: 3, dir: Direction.expense, cents: 9999,
            mainId: 'main_expense_饮食'),
      ];
      final slices = LedgerStats.dimensionSlices(
        rows,
        layer: CategoryLayer.main,
        direction: CategoryDirection.income,
        catalog: catalog,
      );
      expect(slices.map((s) => s.name).toList(), ['奖学金', '生活费']);
      expect(slices.fold<int>(0, (a, s) => a + s.cents), 60000);
    });

    test('副类别按 sub 层独立聚合', () {
      final rows = [
        dim(id: 1, dir: Direction.expense, cents: 8000,
            subId: 'sub_expense_旅游'),
        dim(id: 2, dir: Direction.expense, cents: 2000,
            subId: 'sub_expense_旅游'),
        dim(id: 3, dir: Direction.expense, cents: 5000,
            subId: 'sub_expense_恋爱'),
      ];
      final slices = LedgerStats.dimensionSlices(
        rows,
        layer: CategoryLayer.sub,
        direction: CategoryDirection.expense,
        catalog: catalog,
      );
      expect(slices.first.name, '旅游');
      expect(slices.first.cents, 10000);
    });

    test('异常账目（excluded）不参与切片', () {
      final rows = [
        dim(id: 1, dir: Direction.expense, cents: 5000,
            mainId: 'main_expense_饮食'),
        dim(id: 2, dir: Direction.expense, cents: 9999,
            mainId: 'main_expense_购物', excluded: true),
      ];
      final slices = LedgerStats.dimensionSlices(
        rows,
        layer: CategoryLayer.main,
        direction: CategoryDirection.expense,
        catalog: catalog,
      );
      expect(slices.map((s) => s.name).toList(), ['饮食']);
    });

    test('按月份过滤', () {
      final rows = [
        dim(id: 1, dir: Direction.expense, cents: 1000,
            day: '2026-12-05', mainId: 'main_expense_饮食'),
        dim(id: 2, dir: Direction.expense, cents: 2000,
            day: '2026-11-20', mainId: 'main_expense_饮食'),
      ];
      final slices = LedgerStats.dimensionSlices(
        rows,
        layer: CategoryLayer.main,
        direction: CategoryDirection.expense,
        catalog: catalog,
        month: '2026-12',
      );
      expect(slices.single.cents, 1000);
    });
  });
}
