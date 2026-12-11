import '../core/app_defaults.dart';
import 'ledger_entry.dart';

/// 第 7 点「月预算」。**与 [DayThresholdEngine] 完全独立，不共用引擎**。
///
/// 只负责「这个月还有多少钱」= 剩余预算，以及日均可用；
/// 不参与日历标色，不影响日阈值，也不与钱包额度求和。
class MonthBudgetEngine {
  final int budgetCents;

  const MonthBudgetEngine({this.budgetCents = AppDefaults.monthlyBudgetCents});

  MonthBudgetView view({
    required String month,
    required int spentCents,
    required DateTime today,
  }) {
    final p = month.split('-');
    final year = int.parse(p[0]);
    final m = int.parse(p[1]);
    final totalDays = daysInMonth(year, m);
    final isCurrentMonth = today.year == year && today.month == m;
    final daysLeft = isCurrentMonth ? (totalDays - today.day + 1) : totalDays;
    return MonthBudgetView(
      month: month,
      budgetCents: budgetCents,
      spentCents: spentCents,
      daysLeft: daysLeft < 1 ? 1 : daysLeft,
      totalDays: totalDays,
      isCurrentMonth: isCurrentMonth,
    );
  }
}

class MonthBudgetView {
  final String month;
  final int budgetCents;
  final int spentCents;
  final int daysLeft;
  final int totalDays;
  final bool isCurrentMonth;

  const MonthBudgetView({
    required this.month,
    required this.budgetCents,
    required this.spentCents,
    required this.daysLeft,
    required this.totalDays,
    required this.isCurrentMonth,
  });

  /// 可为负（超支），UI 按负号显示，不截断。
  int get remainingCents => budgetCents - spentCents;

  /// 剩余预算按当月剩余天数均摊；整数分，向下取整。
  int get dailyAvailableCents =>
      remainingCents <= 0 ? 0 : remainingCents ~/ daysLeft;

  /// 比例仅用于进度条宽度，不用于任何金额计算。
  double get usedRatio =>
      budgetCents <= 0 ? 0 : (spentCents / budgetCents).clamp(0.0, 1.5);

  bool get overspent => spentCents > budgetCents;
}
