import '../core/app_defaults.dart';

/// 第 9 点：钱包是**虚拟信封额度**，同时是分类汇总的一级维度。
///
/// 用户只定义了 4 个钱包（饮食 / 购物 / 旅游 / 恋爱）。真实支付宝账单里
/// 还有「交通出行 / 生活服务 / 充值缴费 / 信用借还」这些无法硬塞进任何一个
/// 信封的支出，所以加一个**无额度的 other 兜底**——它只出现在分类汇总里，
/// 不出现在钱包额度卡上，也不参与任何额度计算。这样既不丢账，也不改用户口径。
class WalletInfo {
  final String id;
  final String name;
  final int? monthlyQuotaCents;
  final int colorValue;
  final bool isFallback;

  const WalletInfo(
    this.id,
    this.name,
    this.monthlyQuotaCents,
    this.colorValue,
    this.isFallback,
  );
}

/// 阶段 2 的 AI 分类 / 用户规则回写还没做，这里用支付宝 CSV 自带的
/// `交易分类` 字段做确定性映射。规则集中在这一张表，阶段 2 接入后
/// 只需把 `CategoryRules.walletIdFor` 换成「用户规则优先 → 本表兜底」。
class CategoryRules {
  const CategoryRules._();

  static const String other = 'other';

  /// 用户定义的 4 个钱包。额度**只读 AppDefaults**，避免两处各写一份数字。
  static List<WalletInfo> get wallets => [
        for (final w in AppDefaults.wallets)
          WalletInfo(w.id, w.name, w.monthlyQuotaCents, _colorFor(w.id), false),
      ];

  /// 含兜底；分类汇总页用。
  static List<WalletInfo> get allWallets => [
        ...wallets,
        const WalletInfo(other, '其他日常', null, 0xFF9AA3AE, true),
      ];

  static int _colorFor(String id) => switch (id) {
        'food' => 0xFF4C9A6F,
        'shopping' => 0xFFE0A44A,
        'travel' => 0xFF5B8FD9,
        'love' => 0xFFD97A93,
        _ => 0xFF9AA3AE,
      };

  static WalletInfo info(String id) => allWallets.firstWhere(
        (w) => w.id == id,
        orElse: () => allWallets.last,
      );

  /// 支付宝原生交易分类 → 一级钱包。
  /// 「交通出行」是日常通勤（地铁 / 打车），**不属于旅游信封**，走 other 兜底；
  /// 「文化休闲」偏休闲出游，暂归旅游。两处判断可随时改，不影响用户口径。
  static const Map<String, String> _byType = {
    '餐饮美食': 'food',
    '食品': 'food',
    '日用百货': 'shopping',
    '数码电器': 'shopping',
    '服饰装扮': 'shopping',
    '美容美发': 'shopping',
    '文化休闲': 'travel',
    '旅游': 'travel',
    '酒店旅行': 'travel',
    '礼物': 'love',
    '礼品': 'love',
    '恋爱': 'love',
  };

  /// 明细里展示的二级分类名；平台没给分类时从商户/商品说明兜底。
  static String labelFor(String? rawType, String merchant, String productDesc) {
    final t = (rawType ?? '').trim();
    if (t.isNotEmpty) return t;
    final s = '$merchant $productDesc';
    if (s.contains('地铁') || s.contains('公交') || s.contains('打车')) {
      return '交通出行';
    }
    if (s.contains('话费') || s.contains('充值')) return '充值缴费';
    return '未分类';
  }

  static String walletIdFor({
    required String? rawType,
    required String merchant,
    required String productDesc,
  }) {
    final t = (rawType ?? '').trim();
    final direct = _byType[t];
    if (direct != null) return direct;
    final s = '$merchant $productDesc';
    for (final e in _byType.entries) {
      if (e.key.length >= 2 && s.contains(e.key)) return e.value;
    }
    // 关键词兜底（平台分类缺失时）
    if (RegExp(r'餐|饭|外卖|奶茶|咖啡|食堂|超市|水果').hasMatch(s)) return 'food';
    if (RegExp(r'衣|鞋|服饰|淘宝|京东|拼多多|数码').hasMatch(s)) return 'shopping';
    return other;
  }
}
