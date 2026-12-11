import '../core/app_defaults.dart';

/// 日历标色。第 5 点「日阈值」专用，**与第 7 点月预算没有任何联动**。
///
/// 用户口径：
///  - 超过日上限 → 标红
///  - 低于日下限 → **仅标蓝**（不表扬、不预警、不弹提示）
///  - 连续 3 天红 → 只提醒一次
///  - 取消月度上下限，不做月累计判定
///
/// 设计判断：只有「当日有支出」才参与标色，没有交易的日子保持无色。
/// 否则整月空白日都会因为 0 < 20 被标蓝，日历会失去信息量。
enum DayMark { red, blue, none }

class DayThresholdEngine {
  final int upperCents;
  final int? lowerCents;

  const DayThresholdEngine({required this.upperCents, required this.lowerCents});

  factory DayThresholdEngine.fromDefaults() => const DayThresholdEngine(
        upperCents: AppDefaults.dayUpperCents,
        lowerCents: AppDefaults.dayLowerCents,
      );

  DayMark mark(int expenseCents) {
    if (expenseCents <= 0) return DayMark.none;
    if (expenseCents > upperCents) return DayMark.red;
    final lower = lowerCents;
    if (lower != null && expenseCents < lower) return DayMark.blue;
    return DayMark.none;
  }
}

/// 连续 3 天红的提醒排程。纯函数，方便单测。
///
/// 一个连续红色区间只在**第 3 天**产生一次提醒；区间继续延长不再重复提醒。
/// 区间中断后重新计数。蓝色天不打断红色连续性（用户没说会打断，
/// 但蓝色日本身有支出且低于下限，与红色日不相邻时自然断开；
/// 这里按「只有红色日才算连续」处理，语义最直接）。
class RedAlertPlanner {
  final int consecutiveDays;

  const RedAlertPlanner({this.consecutiveDays = AppDefaults.consecutiveRedDays});

  /// [days] 需按日期升序，元素为 (日期 key, 当日是否红)。
  List<String> plan(Iterable<({String day, DayMark mark})> days) {
    final out = <String>[];
    var run = 0;
    var alerted = false;
    for (final d in days) {
      if (d.mark == DayMark.red) {
        run++;
        if (run >= consecutiveDays && !alerted) {
          out.add(d.day);
          alerted = true;
        }
      } else {
        run = 0;
        alerted = false;
      }
    }
    return out;
  }
}
