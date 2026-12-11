/// 分类调色板（2026-12-02 方向二「分类图标 · 卡片流」定稿）。
///
/// 一个类别一个低饱和「描色」，同时驱动三处：图标描边、图标底泡（13% alpha）、
/// 分类管理页色点 / 饼图扇区。选色的唯一标准是**互相可辨**——
/// 主类别四个色在明度、色相上拉开距离，扫一眼就能分。
///
/// 存的是 ARGB int，直接写进 `category_dim.color_value`。
/// 改这里的值必须同步在 `database.dart` 加一条迁移，否则已装机器的旧库不会变。
abstract final class CategoryPalette {
  // ── 支出主类别 ────────────────────────────────────────────────────────────
  static const food = 0xFFC2703E; // 饮食：暖橙棕
  static const shopping = 0xFF3E6B8A; // 购物：雾蓝
  static const transport = 0xFF5C7A5C; // 交通：墨绿灰
  static const lodging = 0xFF7A6A8A; // 住宿：紫灰

  // ── 收入主类别 ────────────────────────────────────────────────────────────
  static const scholarship = 0xFFB08A3E; // 奖学金：金铜
  static const allowance = 0xFF2F7A5C; // 生活费：收入绿
  static const research = 0xFF8A5A7A; // 科研奖金：莓紫

  /// 未归类兜底（图标「三个点」同色）。
  static const other = 0xFF9AA0A6;

  // ── 副类别 ────────────────────────────────────────────────────────────────
  /// 副类别只出无图标色点，同一个色板里取，保证和主类别不撞得太近。
  static const subTravel = 0xFF4E7C9B;
  static const subLove = 0xFFB06A7C;
  static const subDaily = 0xFF8A8F96;
  static const subParent = 0xFF7A8A7E;
  static const subSchool = 0xFF5C7A5C;
  static const subLab = 0xFF9A8552;
  static const subCompany = 0xFF4E7C9B;
  static const subSalary = 0xFF8A5A7A;

  // ── 支付方式 ──────────────────────────────────────────────────────────────
  static const wechat = 0xFF3F8A62;
  static const alipay = 0xFF3E6B8A;
}
