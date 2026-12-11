import 'package:flutter/material.dart';

import '../../domain/day_threshold.dart';
import '../../domain/ledger_entry.dart';
import '../../domain/stats.dart';
import '../theme.dart';

/// 第 5 点：日历明细与日阈值标色。
/// 标色**只**来自 [DayAgg.mark]（日阈值），月预算完全不参与，
/// 两套系统在这里也没有任何代码耦合。
class CalendarView extends StatelessWidget {
  final String month;
  final Map<String, DayAgg> agg;
  final String? selectedDay;
  final ValueChanged<String?> onSelectDay;

  const CalendarView({
    super.key,
    required this.month,
    required this.agg,
    required this.selectedDay,
    required this.onSelectDay,
  });

  @override
  Widget build(BuildContext context) {
    final p = month.split('-');
    final year = int.parse(p[0]);
    final m = int.parse(p[1]);
    final total = daysInMonth(year, m);
    final lead = DateTime(year, m, 1).weekday - 1; // 周一为第一列

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            for (final d in const ['一', '二', '三', '四', '五', '六', '日'])
              Expanded(
                child: Center(
                  child: Text(d,
                      style: const TextStyle(
                          color: AppColors.inkFaint, fontSize: 11.5)),
                ),
              ),
          ],
        ),
        const SizedBox(height: 8),
        LayoutBuilder(
          builder: (context, box) {
            const gap = 6.0;
            final cell =
                (box.maxWidth - gap * 6) / 7;
            return Wrap(
              spacing: gap,
              runSpacing: gap,
              children: [
                for (var i = 0; i < lead; i++)
                  SizedBox(width: cell, height: cell),
                for (var d = 1; d <= total; d++)
                  _DayCell(
                    size: cell,
                    day: '$month-${d.toString().padLeft(2, '0')}',
                    number: d,
                    agg: agg['$month-${d.toString().padLeft(2, '0')}'],
                    selected: selectedDay ==
                        '$month-${d.toString().padLeft(2, '0')}',
                    onTap: () => onSelectDay(
                      selectedDay == '$month-${d.toString().padLeft(2, '0')}'
                          ? null
                          : '$month-${d.toString().padLeft(2, '0')}',
                    ),
                  ),
              ],
            );
          },
        ),
        const SizedBox(height: 14),
        const Row(
          children: [
            _Legend(color: AppColors.markRed, label: '超过日上限'),
            SizedBox(width: 16),
            _Legend(color: AppColors.markBlue, label: '低于日下限'),
          ],
        ),
      ],
    );
  }
}

class _DayCell extends StatelessWidget {
  final double size;
  final String day;
  final int number;
  final DayAgg? agg;
  final bool selected;
  final VoidCallback onTap;

  const _DayCell({
    required this.size,
    required this.day,
    required this.number,
    required this.agg,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final mark = agg?.mark ?? DayMark.none;
    final bg = switch (mark) {
      DayMark.red => AppColors.markRedSoft,
      DayMark.blue => AppColors.markBlueSoft,
      DayMark.none => AppColors.surface,
    };
    final fg = switch (mark) {
      DayMark.red => AppColors.markRed,
      DayMark.blue => AppColors.markBlue,
      DayMark.none => AppColors.ink,
    };
    final net = agg?.netExpenseCents ?? 0;
    return Material(
      color: bg,
      borderRadius: BorderRadius.circular(11),
      child: InkWell(
        borderRadius: BorderRadius.circular(11),
        onTap: onTap,
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(11),
            border: Border.all(
              color: selected ? AppColors.primary : AppColors.line,
              width: selected ? 1.6 : 1,
            ),
          ),
          padding: const EdgeInsets.all(4),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('$number',
                  style: TextStyle(
                      color: fg,
                      fontSize: 12.5,
                      fontWeight: FontWeight.w700)),
              if (net > 0)
                Text('${net ~/ 100}',
                    style: TextStyle(
                        color: fg,
                        fontSize: 9.5,
                        fontWeight: FontWeight.w500)),
            ],
          ),
        ),
      ),
    );
  }
}

class _Legend extends StatelessWidget {
  final Color color;
  final String label;
  const _Legend({required this.color, required this.label});

  @override
  Widget build(BuildContext context) => Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 6),
          Text(label,
              style: const TextStyle(color: AppColors.inkSub, fontSize: 11.5)),
        ],
      );
}
