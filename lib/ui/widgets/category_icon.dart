import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'svg_path.dart';

/// 主类别专属线描图标（2026-12-02 设计定稿：方向二「分类图标 · 卡片流」）。
///
/// 一个类别一个实物隐喻，形状差异拉到最大——只靠颜色区分类别在色弱下会失效，
/// 所以「色 + 形」双通道。规格见 `design-demos/ui-v2/direction-approved.md`。
///
/// 全部在 24×24 坐标系内绘制，`canvas.scale` 之后描边宽度保持 1.7 自动缩放，
/// 与设计稿的 SVG 完全同源（路径字符串直接粘贴）。
enum CategoryGlyph {
  food, // 饮食：碗 + 两道热气
  shopping, // 购物：购物袋 + 提手
  transport, // 交通：地铁车厢 + 轨道
  lodging, // 住宿：小房子
  more, // 其他 / 未归类：三个点
  scholarship, // 奖学金：学士帽 + 流苏
  allowance, // 生活费：钱包 + 硬币
  research, // 科研奖金：烧瓶 + 液面
}

/// 分类 id 或中文名 → 图标。
///
/// 优先按 id 后缀匹配（`main_expense_饮食`），也兼容直接传中文名；
/// 认不出来就给「三个点」——不猜、不借用别的类别图标，避免误导。
CategoryGlyph glyphOf(String? key) {
  if (key == null || key.isEmpty) return CategoryGlyph.more;
  if (key.contains('饮食')) return CategoryGlyph.food;
  if (key.contains('购物')) return CategoryGlyph.shopping;
  if (key.contains('交通')) return CategoryGlyph.transport;
  if (key.contains('住宿')) return CategoryGlyph.lodging;
  if (key.contains('奖学金')) return CategoryGlyph.scholarship;
  if (key.contains('生活费')) return CategoryGlyph.allowance;
  if (key.contains('科研')) return CategoryGlyph.research;
  return CategoryGlyph.more;
}

/// 图标名（用于分类管理页显示，未命中返回空串）。
String glyphLabel(CategoryGlyph g) => switch (g) {
      CategoryGlyph.food => '饮食',
      CategoryGlyph.shopping => '购物',
      CategoryGlyph.transport => '交通',
      CategoryGlyph.lodging => '住宿',
      CategoryGlyph.more => '其他',
      CategoryGlyph.scholarship => '奖学金',
      CategoryGlyph.allowance => '生活费',
      CategoryGlyph.research => '科研奖金',
    };

/// 纯线描路径（24×24 坐标）。带矩形/圆的图形用组合 Path 拼。
final Map<CategoryGlyph, Path> _pathCache = {};

Path glyphPath(CategoryGlyph g) =>
    _pathCache.putIfAbsent(g, () => _buildPath(g));

Path _buildPath(CategoryGlyph g) {
  switch (g) {
    case CategoryGlyph.food:
      return svgPath(
        'M4 12h16c0 4.4-3.6 7.5-8 7.5S4 16.4 4 12z'
        'M8.4 4.2c0 1.9 1.1 2.8 1.1 4.9'
        'M13.4 3.7c0 2.1 1.1 3 1.1 5.3',
      );
    case CategoryGlyph.shopping:
      return svgPath(
        'M5.6 8h12.8l-1.2 11.1a1 1 0 0 1-1 .9H7.8a1 1 0 0 1-1-.9L5.6 8z'
        'M9.2 8V6.6a2.8 2.8 0 0 1 5.6 0V8',
      );
    case CategoryGlyph.transport:
      // 车厢用 RRect 而不是 path：圆角矩形手写路径容易把四个角画歪。
      return Path()
        ..addRRect(RRect.fromLTRBR(
            5.2, 3.4, 18.8, 16.6, const Radius.circular(2.6)))
        ..moveTo(5.2, 10.4)
        ..lineTo(18.8, 10.4)
        ..moveTo(9.6, 20.2)
        ..lineTo(11, 16.6)
        ..moveTo(14.4, 20.2)
        ..lineTo(13, 16.6);
    case CategoryGlyph.lodging:
      return svgPath(
        'M3.4 10.6L12 3.7l8.6 6.9'
        'M5.6 9.7V20h12.8V9.7'
        'M10 20v-4.9h4V20',
      );
    case CategoryGlyph.more:
      return Path()
        ..addOval(Rect.fromCircle(center: const Offset(8, 12), radius: 1.35))
        ..addOval(Rect.fromCircle(center: const Offset(12, 12), radius: 1.35))
        ..addOval(Rect.fromCircle(center: const Offset(16, 12), radius: 1.35));
    case CategoryGlyph.scholarship:
      return svgPath(
        'M2.8 9.2L12 5.1l9.2 4.1L12 13.3 2.8 9.2z'
        'M7 11.2v4.3c0 1.4 2.2 2.5 5 2.5s5-1.1 5-2.5v-4.3'
        'M21.2 9.2v5.2',
      );
    case CategoryGlyph.allowance:
      return Path()
        ..addRRect(RRect.fromLTRBR(
            3.4, 6.6, 20.6, 18.6, const Radius.circular(2.6)))
        ..moveTo(3.4, 10.6)
        ..lineTo(20.6, 10.6)
        ..addOval(Rect.fromCircle(center: const Offset(16.6, 14.6), radius: 1.4));
    case CategoryGlyph.research:
      return svgPath(
        'M10 3.4h4'
        'M11 3.4v4.7L6.2 18.3A1.8 1.8 0 0 0 7.8 21h8.4a1.8 1.8 0 0 0 1.6-2.7L13 8.1V3.4'
        'M8.4 14.8h7.2',
      );
  }
}

/// 主类别图标方块：色底（描色 13% alpha）+ 线描图标。
///
/// 尺寸沿用设计稿三档：流水行 36、管理页 28、总览 44；
/// 圆角 = 边长 / 3，图标可见边长 = 边长 × [glyphRatio]。
class CategoryIcon extends StatelessWidget {
  final CategoryGlyph glyph;
  final Color color;
  final double size;
  final double glyphRatio;
  final bool showBackground;

  const CategoryIcon({
    super.key,
    required this.glyph,
    required this.color,
    this.size = 36,
    this.glyphRatio = 0.47,
    this.showBackground = true,
  });

  /// 便捷构造：直接给分类 id 或名称。
  factory CategoryIcon.of(
    String? categoryKey, {
    Key? widgetKey,
    required Color color,
    double size = 36,
    double glyphRatio = 0.47,
    bool showBackground = true,
  }) =>
      CategoryIcon(
        key: widgetKey,
        glyph: glyphOf(categoryKey),
        color: color,
        size: size,
        glyphRatio: glyphRatio,
        showBackground: showBackground,
      );

  @override
  Widget build(BuildContext context) {
    final bg = Color((color.toARGB32() & 0x00FFFFFF) | 0x21000000);
    final side = size * glyphRatio;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: showBackground ? bg : null,
        borderRadius: BorderRadius.circular(size / 3),
      ),
      alignment: Alignment.center,
      child: CustomPaint(
        size: Size.square(side),
        painter: _GlyphPainter(glyph, color),
      ),
    );
  }
}

class _GlyphPainter extends CustomPainter {
  final CategoryGlyph glyph;
  final Color color;

  _GlyphPainter(this.glyph, this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final s = math.max(size.width, size.height);
    if (s <= 0) return;
    canvas.save();
    canvas.scale(s / 24);
    canvas.drawPath(
      glyphPath(glyph),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.7
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..color = color
        ..isAntiAlias = true,
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _GlyphPainter old) =>
      old.glyph != glyph || old.color != color;
}
