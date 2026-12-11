/// 攒钱目标（改版 v3 / P6）。
///
/// 参考支付宝小荷包：名称 + 已攒金额（大字）+ 可选进度 + 可选倒计时。
/// 目标金额 [targetCents] 与截止日 [deadline] **都可空、且互相独立**：
/// - 金额空 → 不显示进度条 / 百分比 / 完成率，退化成纯存钱罐；
/// - 日期空 → 不显示「还有 N 天」，也不显示「月均需攒多少」；
/// - 两者都空 → 合法，只累计已攒金额。
///
/// 纯 Dart、无 IO，可单测。数据来源是数据库 `goals` 表。
library;

import '../core/money.dart';

class SavingGoal {
  final String id;
  final String name;

  /// 目标金额（分）。`null` = 不设目标金额。
  final int? targetCents;

  /// 截止日期。`null` = 不设截止日。
  final DateTime? deadline;

  final int savedCents;

  const SavingGoal({
    required this.id,
    required this.name,
    this.targetCents,
    this.deadline,
    this.savedCents = 0,
  });

  bool get hasTarget => targetCents != null;
  bool get hasDeadline => deadline != null;

  /// 已完成 / 超额（目标金额为空时无意义，恒 false）。
  bool get reached => hasTarget && savedCents >= targetCents!;

  /// 进度 0.0 ~ 1.0（目标金额为空或 <=0 时返回 0）。
  double get progressRatio {
    final t = targetCents;
    if (t == null || t <= 0) return 0;
    if (savedCents >= t) return 1;
    return savedCents / t;
  }

  /// 还剩多少天（截止日为空或已过期时返回 null / 0）。
  /// 返回负数表示已过期，0 表示今天到期。
  int? get daysLeft {
    final d = deadline;
    if (d == null) return null;
    final today = _dateOnly(DateTime.now());
    return d.difference(today).inDays;
  }

  /// 月均需攒多少分。截止日为空或已过期时为 null。
  int? get monthlyNeeded {
    if (!hasTarget || !hasDeadline) return null;
    final left = daysLeft!;
    if (left <= 0) return null;
    final months = (left / 30).ceil() < 1 ? 1 : (left / 30).ceil();
    final need = targetCents! - savedCents;
    if (need <= 0) return 0;
    return need ~/ months;
  }

  /// 截止日的展示字符串，如「2027-11-30」；无截止日返回空串。
  String get deadlineLabel {
    final d = deadline;
    if (d == null) return '';
    return '${d.year}-${_pad2(d.month)}-${_pad2(d.day)}';
  }

  static String _pad2(int n) => n.toString().padLeft(2, '0');

  static DateTime _dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);
}

/// 从数据库 `goals` 表的一行构造（id/name 必填，其余可空）。
/// 用工厂方法而不是直接把 drift 的 Goal 类型耦合进领域层。
SavingGoal savingGoalFromRow({
  required String id,
  required String name,
  int? targetCents,
  DateTime? deadline,
  int savedCents = 0,
}) =>
    SavingGoal(
      id: id,
      name: name,
      targetCents: targetCents,
      deadline: deadline,
      savedCents: savedCents,
    );

/// 供 UI 快速格式化目标金额（可空 → 空串）。
String goalTargetLabel(int? targetCents) =>
    targetCents == null ? '' : Money.formatYuan(targetCents);
