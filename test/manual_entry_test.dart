import 'package:test/test.dart';

import 'package:alex_cashflow/data/models/models.dart';
import 'package:alex_cashflow/domain/category_dimension.dart';
import 'package:alex_cashflow/domain/ledger_entry.dart';
import 'package:alex_cashflow/domain/stats.dart';

/// 手工记账（P5）领域层回归：三层分类字段构造 + 与饼图统计的联动。
void main() {
  final catalog = CategoryDimCatalog.seeded();

  LedgerEntry manual({
    required int id,
    required Direction direction,
    required int cents,
    String day = '2026-12-10',
    String? mainId,
    String? subId,
    String? methodId,
    String? purpose,
    String? counterparty,
  }) =>
      LedgerEntry(
        id: id,
        sourceTxnId: 'manual:$id',
        occurredAt: dateFromKey(day),
        direction: direction,
        amountCents: cents,
        merchant: direction == Direction.income ? '收入' : '支出',
        productDesc: purpose ?? '',
        source: Source.manual,
        walletId: 'other',
        categoryName: '',
        mainCategoryId: mainId,
        subCategoryId: subId,
        methodId: methodId,
        purpose: purpose,
        counterparty: counterparty,
      );

  group('手工记账 · 三层分类字段', () {
    test('categoryIdFor 按层返回对应 id', () {
      final e = manual(
        id: 1,
        direction: Direction.expense,
        cents: 1200,
        mainId: 'main_expense_饮食',
        subId: 'sub_expense_日常生活',
        methodId: 'method_both_微信',
      );
      expect(e.categoryIdFor(CategoryLayer.main), 'main_expense_饮食');
      expect(e.categoryIdFor(CategoryLayer.sub), 'sub_expense_日常生活');
      expect(e.categoryIdFor(CategoryLayer.method), 'method_both_微信');
    });

    test('三层都可为「无」：categoryIdFor 返回 null', () {
      final e = manual(id: 1, direction: Direction.expense, cents: 500);
      expect(e.categoryIdFor(CategoryLayer.main), isNull);
      expect(e.categoryIdFor(CategoryLayer.sub), isNull);
      expect(e.categoryIdFor(CategoryLayer.method), isNull);
    });

    test('手工记账金额为正、按方向计支出/收入', () {
      final expense =
          manual(id: 1, direction: Direction.expense, cents: 1200);
      final income = manual(id: 2, direction: Direction.income, cents: 50000);
      expect(expense.countsAsExpense, isTrue);
      expect(income.countsAsIncome, isTrue);
      expect(income.amountCents, 50000);
    });

    test('手工记账落进 dimensionSlices：支出三层各归其类', () {
      final rows = [
        manual(
          id: 1,
          direction: Direction.expense,
          cents: 3000,
          mainId: 'main_expense_饮食',
          subId: 'sub_expense_日常生活',
          methodId: 'method_both_微信',
        ),
        manual(
          id: 2,
          direction: Direction.expense,
          cents: 1500,
          mainId: 'main_expense_购物',
          subId: 'sub_expense_恋爱',
          methodId: 'method_both_支付宝',
        ),
      ];
      final mainSlices = LedgerStats.dimensionSlices(
        rows,
        layer: CategoryLayer.main,
        direction: CategoryDirection.expense,
        catalog: catalog,
      );
      final subSlices = LedgerStats.dimensionSlices(
        rows,
        layer: CategoryLayer.sub,
        direction: CategoryDirection.expense,
        catalog: catalog,
      );
      expect(mainSlices.map((s) => s.name).toList(), ['饮食', '购物']);
      expect(mainSlices.first.cents, 3000);
      expect(subSlices.map((s) => s.name).toList(), ['日常生活', '恋爱']);
    });

    test('手工收入记账走 income 方向、method 层用 both 匹配', () {
      final rows = [
        manual(
          id: 1,
          direction: Direction.income,
          cents: 100000,
          mainId: 'main_income_生活费',
          subId: 'sub_income_父母',
          methodId: 'method_both_微信',
        ),
      ];
      final methodSlices = LedgerStats.dimensionSlices(
        rows,
        layer: CategoryLayer.method,
        direction: CategoryDirection.income,
        catalog: catalog,
      );
      expect(methodSlices.single.name, '微信');
      expect(methodSlices.single.cents, 100000);
    });
  });
}
