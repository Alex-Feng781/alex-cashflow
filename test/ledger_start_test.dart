import 'package:alex_cashflow/core/app_defaults.dart';
import 'package:alex_cashflow/data/models/models.dart';
import 'package:alex_cashflow/domain/ledger_entry.dart';
import 'package:alex_cashflow/domain/stats.dart';
import 'package:test/test.dart';

LedgerEntry at(DateTime when, {int id = 1, int cents = 1000}) => LedgerEntry(
      id: id,
      sourceTxnId: 'T$id',
      occurredAt: when,
      direction: Direction.expense,
      amountCents: cents,
      merchant: '食堂',
      productDesc: '午餐',
      walletId: 'food',
      categoryName: '餐饮美食',
    );

void main() {
  group('账本零基 · 2026-12-01 起算', () {
    // 对外分发版没有起算日（别人的库本来就是空的），这一组只对个人版成立。
    if (AppDefaults.publicBuild) {
      test('公版不设起算日', () {
        expect(AppDefaults.ledgerStart.year, 2000);
      });
      return;
    }

    final start = AppDefaults.ledgerStart;

    test('11 月 30 日 23:59 的账不进新账本', () {
      final old = at(DateTime(2026, 11, 30, 23, 59));
      expect(LedgerStats.sinceDate([old], start), isEmpty);
    });

    test('12 月 1 日 00:00 的账保留（含边界当天）', () {
      final first = at(DateTime(2026, 12, 1));
      expect(LedgerStats.sinceDate([first], start), hasLength(1));
    });

    test('12 月之后的账全部保留，顺序不变', () {
      final newer = at(DateTime(2026, 12, 5), id: 2);
      final older = at(DateTime(2026, 12, 2), id: 3);
      final kept = LedgerStats.sinceDate([newer, older], start);
      expect(kept.map((e) => e.id), [2, 3]);
    });

    test('起算日之前的账被整体剔除，统计从 0 开始', () {
      final entries = [
        at(DateTime(2026, 11, 9), id: 1, cents: 3000),
        at(DateTime(2026, 11, 20), id: 2, cents: 2000),
      ];
      expect(LedgerStats.netExpenseCents(
          LedgerStats.sinceDate(entries, start)), 0);
    });
  });
}
