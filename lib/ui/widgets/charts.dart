import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../domain/stats.dart';
import '../theme.dart';
import 'amount.dart';

/// 自绘图表，不引第三方图表库：版本 API 稳定、样式能完全按「简约」收敛，
/// 也避免 fl_chart 大版本差异导致打包失败。

/// 月度 / 季度趋势折线图（2026-12-01 口径：柱状图改折线）。
///
/// 折线画「支出」这条线（业务净支出口径）；若数据里还有收入，
/// 第二根浅色虚线画收入，供对比。空周期点落在 0 基线。
class PeriodLineChart extends StatelessWidget {
  final List<PeriodBar> bars;
  const PeriodLineChart({super.key, required this.bars});

  @override
  Widget build(BuildContext context) => SizedBox(
        height: 168,
        child: CustomPaint(
          painter: _LinePainter(bars),
          size: Size.infinite,
        ),
      );
}

class _LinePainter extends CustomPainter {
  final List<PeriodBar> bars;
  _LinePainter(this.bars);

  static const _top = 18.0;
  static const _bottom = 30.0;

  @override
  void paint(Canvas canvas, Size size) {
    if (bars.isEmpty) return;
    final plotH = size.height - _top - _bottom;
    final n = bars.length;
    final stepX = n <= 1 ? 0.0 : size.width / (n - 1);
    final maxVal =
        bars.fold<int>(1, (m, b) => math.max(m, b.maxCents));

    double xAt(int i) => n <= 1 ? size.width / 2 : stepX * i;
    double yAt(int cents) => _top + plotH * (1 - cents / maxVal);

    // 基线。
    final baseLine = Paint()
      ..color = AppColors.line
      ..strokeWidth = 1;
    canvas.drawLine(
        Offset(0, _top + plotH), Offset(size.width, _top + plotH), baseLine);

    // 收入虚线（若有收入数据）。
    final hasIncome = bars.any((b) => b.incomeCents > 0);
    if (hasIncome) {
      final incomePath = Path();
      for (var i = 0; i < n; i++) {
        final p = Offset(xAt(i), yAt(bars[i].incomeCents));
        i == 0 ? incomePath.moveTo(p.dx, p.dy) : incomePath.lineTo(p.dx, p.dy);
      }
      canvas.drawPath(
        incomePath,
        Paint()
          ..color = AppColors.inkFaint
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.5,
      );
    }

    // 支出折线（主色）+ 数据点。
    final expensePath = Path();
    for (var i = 0; i < n; i++) {
      final p = Offset(xAt(i), yAt(bars[i].expenseCents));
      i == 0 ? expensePath.moveTo(p.dx, p.dy) : expensePath.lineTo(p.dx, p.dy);
    }
    canvas.drawPath(
      expensePath,
      Paint()
        ..color = AppColors.primary
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
    final dotFill = Paint()..color = AppColors.surface;
    final dotStroke = Paint()
      ..color = AppColors.primary
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    for (var i = 0; i < n; i++) {
      final c = Offset(xAt(i), yAt(bars[i].expenseCents));
      canvas.drawCircle(c, 3.2, dotFill);
      canvas.drawCircle(c, 3.2, dotStroke);
    }

    // X 轴标签。
    for (var i = 0; i < n; i++) {
      _label(canvas, bars[i].label, Offset(xAt(i), _top + plotH + 10),
          stepX == 0 ? size.width : stepX);
    }
  }

  void _label(Canvas canvas, String text, Offset center, double maxW) {
    final tp = TextPainter(
      text: TextSpan(
        text: text,
        style: const TextStyle(color: AppColors.inkSub, fontSize: 10.5),
      ),
      textDirection: TextDirection.ltr,
    )..layout(maxWidth: maxW);
    tp.paint(canvas, Offset(center.dx - tp.width / 2, center.dy));
  }

  @override
  bool shouldRepaint(covariant _LinePainter old) => old.bars != bars;
}

/// 三层分类切片用的环形图。与 [DonutChart] 同为自绘环形，
/// 但切片类型是 [DimensionSlice]（带「其他」桶 + 自定义颜色）。
class DimensionDonutChart extends StatelessWidget {
  final List<DimensionSlice> slices;
  final int totalCents;
  final String centerLabel;

  const DimensionDonutChart({
    super.key,
    required this.slices,
    required this.totalCents,
    required this.centerLabel,
  });

  @override
  Widget build(BuildContext context) => SizedBox(
        height: 176,
        child: CustomPaint(
          painter: _DimensionDonutPainter(slices, totalCents, centerLabel),
          size: Size.infinite,
        ),
      );
}

class _DimensionDonutPainter extends CustomPainter {
  final List<DimensionSlice> slices;
  final int totalCents;
  final String centerLabel;
  _DimensionDonutPainter(this.slices, this.totalCents, this.centerLabel);

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    // 外缘留 8px 边距：环形 strokeWidth=20，故半径再退 10（半宽），
    // 避免圆环在垂直方向顶满、贴住卡片边缘显得「被截断」。
    final radius = math.min(size.width, size.height) / 2 - 18;
    final rect = Rect.fromCircle(center: center, radius: radius);
    const gap = 0.03;

    if (slices.isEmpty || totalCents <= 0) {
      canvas.drawArc(
        rect,
        0,
        math.pi * 2,
        false,
        Paint()
          ..color = AppColors.surfaceAlt
          ..style = PaintingStyle.stroke
          ..strokeWidth = 20,
      );
    } else {
      var start = -math.pi / 2;
      for (final s in slices) {
        final sweep = math.pi * 2 * (s.cents / totalCents);
        canvas.drawArc(
          rect,
          start + gap,
          math.max(0, sweep - gap * 2),
          false,
          Paint()
            ..color = Color(s.colorValue)
            ..style = PaintingStyle.stroke
            ..strokeWidth = 20
            ..strokeCap = StrokeCap.round,
        );
        start += sweep;
      }
    }

    final tp = TextPainter(
      text: TextSpan(
        children: [
          TextSpan(
            text: '$centerLabel\n',
            style: const TextStyle(color: AppColors.inkSub, fontSize: 10.5),
          ),
          TextSpan(
            text: yuanText(totalCents),
            style: const TextStyle(
                color: AppColors.ink, fontSize: 17, fontWeight: FontWeight.w700),
          ),
        ],
      ),
      textAlign: TextAlign.center,
      textDirection: TextDirection.ltr,
    )..layout(maxWidth: radius * 2 - 28);
    tp.paint(canvas,
        Offset(center.dx - tp.width / 2, center.dy - tp.height / 2));
  }

  @override
  bool shouldRepaint(covariant _DimensionDonutPainter old) =>
      old.slices != slices ||
      old.totalCents != totalCents ||
      old.centerLabel != centerLabel;
}
