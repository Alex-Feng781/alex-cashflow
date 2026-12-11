import 'package:flutter/material.dart';

/// 设计基调：**极简金融精英**（2026-12-02 方向二「分类图标 · 卡片流」定稿）。
///
/// 暖灰底 + 纯白大圆角卡 + 深海军蓝主色。层级靠留白、字号和一层极轻阴影建立，
/// 不靠描边和彩色块堆装饰。只有三处允许出现颜色：
/// 1. 主类别图标（色 + 形双通道识别）
/// 2. 日历的「超上限红 / 低于下限蓝」语义色
/// 3. 收入金额的绿
///
/// 主色换成深海军蓝后，**收入绿独立于主色**——否则「进账」会和「按钮」同一个颜色，
/// 语义塌掉。日历的红/蓝不复用到金额上，避免两套语义互相干扰。
class AppColors {
  // ── 主色：深海军蓝 ────────────────────────────────────────────────────────
  /// 按钮、选中态、强调数字。不做大面积填充。
  static const primary = Color(0xFF12304A);

  /// 主色 8% 左右的浅底，用于选中 chip / 标签底色。
  static const primarySoft = Color(0xFFE8EDF2);

  /// 点缀金铜。极少量（目标卡、特殊提示），不参与信息编码。
  static const accent = Color(0xFFB08A3E);
  static const accentSoft = Color(0xFFF7F2E5);

  // ── 底色与层级 ────────────────────────────────────────────────────────────
  /// 页面底色：暖灰。比纯白低一档，白卡才浮得起来。
  static const bg = Color(0xFFF3F3F0);
  static const surface = Color(0xFFFFFFFF);

  /// 卡内次级底（chip 未选中、tag 底、图表网格底）。
  static const surfaceAlt = Color(0xFFF4F4F1);

  /// 分隔线：暖调浅灰，比底色深一档即可，不要冷灰。
  static const line = Color(0xFFE9E9E4);

  // ── 文字 ──────────────────────────────────────────────────────────────────
  static const ink = Color(0xFF141A20);
  static const inkSub = Color(0xFF4F5A66);

  /// 弱文字。对比度 ≈ 5.4:1（暖灰底），满足正文可读性，不要为了「淡」再往下压。
  static const inkFaint = Color(0xFF626C77);

  // ── 金额 ──────────────────────────────────────────────────────────────────
  /// 支出用深墨色，收入用绿；两者都不用红。
  static const expense = ink;
  static const income = Color(0xFF2F7A5C);

  // ── 日历专用语义色 ────────────────────────────────────────────────────────
  /// 超过日上限 = 红，低于日下限 = 蓝（蓝不含任何评价，不预警不表扬）。
  static const markRed = Color(0xFFD9534A);
  static const markRedSoft = Color(0xFFFBEAE8);
  static const markBlue = Color(0xFF4C8FE0);
  static const markBlueSoft = Color(0xFFEAF2FD);
}

class AppDimens {
  static const screenPad = 20.0;
  static const gap = 12.0;
  static const gapL = 20.0;
  static const radius = 20.0;
  static const radiusSmall = 12.0;
}

class AppShadows {
  const AppShadows._();

  /// 双层轻阴影：近处 1px 定轮廓，远处 28px 做体积。
  /// 总不透明度只有 5%，在暖灰底上刚好让白卡「浮」起来而不脏。
  static const card = [
    BoxShadow(color: Color(0x0D141A20), blurRadius: 2, offset: Offset(0, 1)),
    BoxShadow(color: Color(0x0D141A20), blurRadius: 28, offset: Offset(0, 10)),
  ];
}

class AppTheme {
  const AppTheme._();

  static ThemeData get light {
    final scheme = ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      brightness: Brightness.light,
    ).copyWith(
      surface: AppColors.surface,
      onSurface: AppColors.ink,
      primary: AppColors.primary,
      onPrimary: Colors.white,
      secondary: AppColors.accent,
      outline: AppColors.line,
    );
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: AppColors.bg,
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.bg,
        foregroundColor: AppColors.ink,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: AppColors.ink,
          fontSize: 22,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.4,
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: AppColors.line,
        space: 1,
        thickness: 1,
      ),
      textTheme: const TextTheme(
        bodyMedium: TextStyle(color: AppColors.ink, fontSize: 14),
        bodySmall: TextStyle(color: AppColors.inkSub, fontSize: 12),
      ),
      splashFactory: InkSparkle.splashFactory,
    );
  }
}

/// 卡片统一外壳：白底、大圆角、极轻双层阴影，**不加描边**。
///
/// 描边 + 阴影叠在一起会让边缘发灰发脏；底色已经是暖灰，白卡本身就有边界。
/// 传入 [color] 表示这是特殊底色的卡（如高亮提示），此时不加阴影——
/// 彩色卡加阴影会显廉价。
Widget card({required Widget child, EdgeInsets? padding, Color? color}) =>
    Container(
      width: double.infinity,
      padding: padding ?? const EdgeInsets.all(AppDimens.gapL),
      decoration: BoxDecoration(
        color: color ?? AppColors.surface,
        borderRadius: BorderRadius.circular(AppDimens.radius),
        boxShadow: color == null ? AppShadows.card : null,
      ),
      child: child,
    );
