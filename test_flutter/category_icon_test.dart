import 'package:alex_cashflow/ui/widgets/category_icon.dart';
import 'package:alex_cashflow/ui/widgets/svg_path.dart';
import 'package:flutter_test/flutter_test.dart';

/// 2026-12-02 设计定稿「方向二 · 分类图标」的回归测试。
///
/// 盯两件事：
/// 1. 分类 id / 中文名都能映射到正确的图标（改名不能把图标弄丢）；
/// 2. 每个图标的路径都落在 24×24 画布内，且解析器对 A/C/S 命令的解释正确
///    —— 画歪了在真机上很难发现，所以用 bounds 卡住。
void main() {
  group('分类 → 图标映射', () {
    test('按分类 id 映射到专属图标', () {
      expect(glyphOf('main_expense_饮食'), CategoryGlyph.food);
      expect(glyphOf('main_expense_购物'), CategoryGlyph.shopping);
      expect(glyphOf('main_expense_交通'), CategoryGlyph.transport);
      expect(glyphOf('main_expense_住宿'), CategoryGlyph.lodging);
      expect(glyphOf('main_income_奖学金'), CategoryGlyph.scholarship);
      expect(glyphOf('main_income_生活费'), CategoryGlyph.allowance);
      expect(glyphOf('main_income_科研奖金'), CategoryGlyph.research);
    });

    test('直接传中文名也能命中（旧账没有 id 时走这条）', () {
      expect(glyphOf('住宿'), CategoryGlyph.lodging);
      expect(glyphOf('交通'), CategoryGlyph.transport);
    });

    test('「奖学金」不能被误判成「科研奖金」', () {
      expect(glyphOf('奖学金'), CategoryGlyph.scholarship);
      expect(glyphOf('科研奖金'), CategoryGlyph.research);
    });

    test('认不出来一律给三点，不借用别的类别图标', () {
      expect(glyphOf(null), CategoryGlyph.more);
      expect(glyphOf(''), CategoryGlyph.more);
      expect(glyphOf('main_expense_宠物'), CategoryGlyph.more);
      // 副类别和支付方式没有专属图标，也走兜底。
      expect(glyphOf('sub_expense_旅游'), CategoryGlyph.more);
      expect(glyphOf('method_both_微信'), CategoryGlyph.more);
    });
  });

  group('图标路径', () {
    test('八个图标都有非空路径', () {
      for (final g in CategoryGlyph.values) {
        expect(glyphPath(g).getBounds().isEmpty, isFalse,
            reason: '${glyphLabel(g)} 没有画出任何东西');
      }
    });

    test('所有图标都收在 24×24 画布内（含 1.7 描边余量）', () {
      for (final g in CategoryGlyph.values) {
        final b = glyphPath(g).getBounds();
        expect(b.left, greaterThanOrEqualTo(-0.05),
            reason: '${glyphLabel(g)} 左出界');
        expect(b.top, greaterThanOrEqualTo(-0.05),
            reason: '${glyphLabel(g)} 上出界');
        expect(b.right, lessThanOrEqualTo(24.05),
            reason: '${glyphLabel(g)} 右出界：${b.right}');
        expect(b.bottom, lessThanOrEqualTo(24.05),
            reason: '${glyphLabel(g)} 下出界：${b.bottom}');
      }
    });

    test('住宿是小房子：屋顶比房身宽，整体近似方形', () {
      final b = glyphPath(CategoryGlyph.lodging).getBounds();
      // 屋顶横跨 3.4~20.6，房身 5.6~18.4，所以整体宽度应接近 17。
      expect(b.width, greaterThan(15));
      expect(b.height, greaterThan(15));
    });
  });

  group('SVG path 解析器', () {
    test('M/L/H/V + Z 的包围盒正确', () {
      final b = svgPath('M2 3H10V9L2 9Z').getBounds();
      expect(b.left, 2);
      expect(b.top, 3);
      expect(b.right, 10);
      expect(b.bottom, 9);
    });

    test('相对命令 c/s 解释正确', () {
      // 从 (0,0) 出发两次相对三次曲线，终点应落在 (20,10)。
      final b = svgPath('M0 0c0 4 4 6 10 6s6 2 10 4').getBounds();
      expect(b.right, closeTo(20, 0.01));
      expect(b.bottom, closeTo(10, 0.01));
    });

    test('A 命令能解析且终点落在声明坐标', () {
      // 半圆弧：从 (4,12) 到 (20,12)，半径 8。
      final b = svgPath('M4 12A8 8 0 0 1 20 12').getBounds();
      expect(b.left, closeTo(4, 0.01));
      expect(b.right, closeTo(20, 0.01));
      expect(b.top, lessThan(12)); // 弧向上拱起
    });

    test('小数点省略整数位（-.9 / .5）不会被切错', () {
      final b = svgPath('M0 0L1.5 .5L-.5 2').getBounds();
      expect(b.left, -0.5);
      expect(b.right, 1.5);
      expect(b.bottom, 2);
    });
  });
}
