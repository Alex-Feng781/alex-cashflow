import '../core/money.dart';
import 'category_dimension.dart';
import 'category_rules.dart';
import 'day_threshold.dart';
import 'ledger_entry.dart';

/// 一天的聚合。日历与标色只读它，避免每次全表扫描。
class DayAgg {
  final String day;
  final int expenseCents;
  final int refundCents;
  final int incomeCents;
  final int count;
  final DayMark mark;

  const DayAgg({
    required this.day,
    required this.expenseCents,
    required this.refundCents,
    required this.incomeCents,
    required this.count,
    required this.mark,
  });

  /// 业务净支出 = 支出 − 退款（与 README 主口径一致）。
  int get netExpenseCents => expenseCents - refundCents;
  bool get hasExpense => expenseCents > 0;
}

class WalletSlice {
  final String walletId;
  final String name;
  final int cents;
  final int count;
  final int colorValue;

  const WalletSlice(this.walletId, this.name, this.cents, this.count, this.colorValue);
}

class CategorySlice {
  final String walletId;
  final String name;
  final int cents;
  final int count;

  const CategorySlice(this.walletId, this.name, this.cents, this.count);
}

class PeriodBar {
  final String key;
  final String label;
  final int expenseCents;
  final int incomeCents;

  const PeriodBar(this.key, this.label, this.expenseCents, this.incomeCents);

  int get maxCents => expenseCents > incomeCents ? expenseCents : incomeCents;
}

/// 三层分类切片：某一层（主/副/支付方式）下、按分类项聚合的净额。
///
/// 「无」归入 [isOther] 桶（id 为空、name 为「其他」、灰阶色），
/// 与真实分类项并列，不单独缺省。
class DimensionSlice {
  final String? categoryId;
  final String name;
  final int cents;
  final int count;
  final int colorValue;
  final bool isOther;

  const DimensionSlice({
    required this.categoryId,
    required this.name,
    required this.cents,
    required this.count,
    required this.colorValue,
    this.isOther = false,
  });
}

/// 全部统计口径集中在这里，输入是一组 [LedgerEntry]，纯 Dart、无 IO、可单测。
///
/// 第 8 点：异常账目仍会出现在流水列表里，但 [LedgerEntry.inBaseline] 为 false，
/// 下面每个聚合都通过 `countsAsXxx` 自动把它们从统计基线剔除。
class LedgerStats {
  const LedgerStats._();

  static Iterable<LedgerEntry> inMonth(
          Iterable<LedgerEntry> rows, String month) =>
      rows.where((e) => e.monthKey == month);

  /// 账本零基：只保留 [start] 当天 00:00 及之后的账目。
  ///
  /// 起算日之前的账目**仍完整留在数据库里**，只是不进 UI、不进任何统计
  /// （流水 / 日历 / 搜索 / 饼图 / 结余一律从 0 开始）。
  /// 按日期而非时刻比较，避免「12 月 1 日 08:30」被误判成起算日之前。
  static List<LedgerEntry> sinceDate(
    Iterable<LedgerEntry> rows,
    DateTime start,
  ) {
    final from = DateTime(start.year, start.month, start.day);
    return [
      for (final e in rows)
        if (!e.occurredAt.isBefore(from)) e,
    ];
  }

  /// 业务净支出 = 支出 − 退款；收入另算，中性交易一律不计。
  static int netExpenseCents(Iterable<LedgerEntry> rows) => rows
      .where((e) => e.countsAsExpense || e.countsAsRefund)
      .fold(0, (sum, e) => sum + e.signedExpenseCents);

  static int incomeCents(Iterable<LedgerEntry> rows) => rows
      .where((e) => e.countsAsIncome)
      .fold(0, (sum, e) => sum + e.amountCents);

  /// 「总生成结余」= **历史累计净结余**（全部收入 − 全部净支出）。
  /// 与「这个月还有多少钱」（剩余预算）是两个不同概念，UI 不要混用。
  static int cumulativeNetCents(Iterable<LedgerEntry> rows) =>
      Money.sum(rows.map((e) => e.signedNetCents));

  static Map<String, DayAgg> dailyAgg(
    Iterable<LedgerEntry> rows, {
    DayThresholdEngine? engine,
  }) {
    final marks = engine ?? DayThresholdEngine.fromDefaults();
    final tmp = <String, _DayAccum>{};
    for (final e in rows) {
      final a = tmp.putIfAbsent(e.dayKey, () => _DayAccum());
      a.count++;
      if (e.countsAsExpense) a.expense += e.amountCents;
      if (e.countsAsRefund) a.refund += e.amountCents;
      if (e.countsAsIncome) a.income += e.amountCents;
    }
    return {
      for (final entry in tmp.entries)
        entry.key: DayAgg(
          day: entry.key,
          expenseCents: entry.value.expense,
          refundCents: entry.value.refund,
          incomeCents: entry.value.income,
          count: entry.value.count,
          // 只有当日确实有支出才判标色；按净支出判定（退款会冲减）。
          mark: entry.value.expense > 0
              ? marks.mark(entry.value.expense - entry.value.refund)
              : DayMark.none,
        ),
    };
  }

  /// 按一级钱包汇总「净支出」。零额与负额不进饼图，按金额降序。
  static List<WalletSlice> walletSlices(
    Iterable<LedgerEntry> rows, {
    String? month,
  }) {
    final src = month == null ? rows : inMonth(rows, month);
    final acc = <String, ({int cents, int count})>{};
    for (final e in src) {
      if (!e.countsAsExpense && !e.countsAsRefund) continue;
      final old = acc[e.walletId] ?? (cents: 0, count: 0);
      acc[e.walletId] = (
        cents: old.cents + e.signedExpenseCents,
        count: old.count + 1,
      );
    }
    final out = <WalletSlice>[];
    acc.forEach((id, v) {
      if (v.cents <= 0) return;
      final info = CategoryRules.info(id);
      out.add(WalletSlice(id, info.name, v.cents, v.count, info.colorValue));
    });
    out.sort((a, b) => b.cents.compareTo(a.cents));
    return out;
  }

  /// 按二级分类（支付宝原生交易分类）汇总净支出。
  static List<CategorySlice> categorySlices(
    Iterable<LedgerEntry> rows, {
    String? month,
    String? walletId,
  }) {
    final src = month == null ? rows : inMonth(rows, month);
    final acc = <String, ({int cents, int count, String wallet})>{};
    for (final e in src) {
      if (walletId != null && e.walletId != walletId) continue;
      if (!e.countsAsExpense && !e.countsAsRefund) continue;
      final key = '${e.walletId}|${e.categoryName}';
      final old = acc[key] ??
          (cents: 0, count: 0, wallet: e.walletId);
      acc[key] = (
        cents: old.cents + e.signedExpenseCents,
        count: old.count + 1,
        wallet: old.wallet,
      );
    }
    final out = acc.entries
        .where((e) => e.value.cents > 0)
        .map((e) => CategorySlice(e.value.wallet,
            e.key.split('|').last, e.value.cents, e.value.count))
        .toList()
      ..sort((a, b) => b.cents.compareTo(a.cents));
    return out;
  }

  /// 账本里有数据的最早月份，用于月份切换的下界。
  static String? earliestMonth(Iterable<LedgerEntry> rows) {
    String? out;
    for (final e in rows) {
      if (out == null || e.monthKey.compareTo(out) < 0) out = e.monthKey;
    }
    return out;
  }

  /// 三层分类切片：按 [layer] 聚合、按 [direction]（支出/收入）取账。
  ///
  /// - 只统计基线内的账目；支出取「支出 − 退款」净额，收入取全额。
  /// - 该层为「无」的账目归入「其他」桶（灰阶色）。
  /// - 用 [catalog] 解析分类名与颜色；目录里没有的自定义 id 回退灰阶名。
  /// - 结果按金额降序，「其他」桶也参与排序（不强行垫底）。
  static List<DimensionSlice> dimensionSlices(
    Iterable<LedgerEntry> rows, {
    required CategoryLayer layer,
    required CategoryDirection direction,
    required CategoryDimCatalog catalog,
    String? month,
  }) {
    final src = month == null ? rows : inMonth(rows, month);
    final isExpense = direction == CategoryDirection.expense;

    // 桶 key：真实分类用 id，空分类用哨兵归入「其他」。
    const otherKey = '\u0000other';
    final acc = <String, ({int cents, int count})>{};
    for (final e in src) {
      final bool relevant;
      final int delta;
      if (isExpense) {
        if (!e.countsAsExpense && !e.countsAsRefund) continue;
        relevant = true;
        delta = e.signedExpenseCents;
      } else {
        if (!e.countsAsIncome) continue;
        relevant = true;
        delta = e.amountCents;
      }
      if (!relevant) continue;
      final id = e.categoryIdFor(layer);
      final key = id ?? otherKey;
      final old = acc[key] ?? (cents: 0, count: 0);
      acc[key] = (cents: old.cents + delta, count: old.count + 1);
    }

    final out = <DimensionSlice>[];
    acc.forEach((key, v) {
      if (v.cents <= 0) return;
      if (key == otherKey) {
        out.add(DimensionSlice(
          categoryId: null,
          name: '其他',
          cents: v.cents,
          count: v.count,
          colorValue: 0xFF9AA3AE,
          isOther: true,
        ));
      } else {
        final item = catalog.byId(key);
        out.add(DimensionSlice(
          categoryId: key,
          name: item?.name ?? key,
          cents: v.cents,
          count: v.count,
          colorValue: item?.colorValue ?? 0xFF9AA3AE,
        ));
      }
    });
    out.sort((a, b) => b.cents.compareTo(a.cents));
    return out;
  }

  /// 最近 [count] 个月的柱状数据（含空月，让趋势连贯）。
  static List<PeriodBar> monthlyBars(
    Iterable<LedgerEntry> rows, {
    required DateTime anchor,
    int count = 6,
  }) {
    final byMonth = <String, ({int exp, int inc})>{};
    for (final e in rows) {
      final old = byMonth[e.monthKey] ?? (exp: 0, inc: 0);
      byMonth[e.monthKey] = (
        exp: old.exp + (e.countsAsExpense ? e.amountCents : 0) -
            (e.countsAsRefund ? e.amountCents : 0),
        inc: old.inc + (e.countsAsIncome ? e.amountCents : 0),
      );
    }
    final out = <PeriodBar>[];
    for (var i = count - 1; i >= 0; i--) {
      final d = DateTime(anchor.year, anchor.month - i, 1);
      final key = LedgerEntry.monthKeyOf(d);
      final v = byMonth[key] ?? (exp: 0, inc: 0);
      out.add(PeriodBar(key, '${d.month}月', v.exp < 0 ? 0 : v.exp, v.inc));
    }
    return out;
  }

  /// 最近 [count] 个季度的柱状数据。
  static List<PeriodBar> quarterlyBars(
    Iterable<LedgerEntry> rows, {
    required DateTime anchor,
    int count = 4,
  }) {
    final byQuarter = <String, ({int exp, int inc})>{};
    for (final e in rows) {
      final old = byQuarter[e.quarterKey] ?? (exp: 0, inc: 0);
      byQuarter[e.quarterKey] = (
        // 与 monthlyBars 同一口径：支出 − 退款，退款冲减。
        exp: old.exp + (e.countsAsExpense ? e.amountCents : 0) -
            (e.countsAsRefund ? e.amountCents : 0),
        inc: old.inc + (e.countsAsIncome ? e.amountCents : 0),
      );
    }
    // 用「全局季度序号」回溯，避免跨年时负索引被 Dart 的向零整除截断。
    final currentQ = ((anchor.month - 1) ~/ 3) + 1;
    final absNow = anchor.year * 4 + currentQ - 1;
    final out = <PeriodBar>[];
    for (var i = count - 1; i >= 0; i--) {
      final abs = absNow - i;
      final year = abs ~/ 4;
      final q = abs % 4 + 1;
      final key = '$year-Q$q';
      final v = byQuarter[key] ?? (exp: 0, inc: 0);
      out.add(PeriodBar(key, '${year.toString().substring(2)} Q$q',
          v.exp < 0 ? 0 : v.exp, v.inc));
    }
    return out;
  }
}

class _DayAccum {
  int expense = 0;
  int refund = 0;
  int income = 0;
  int count = 0;
}
