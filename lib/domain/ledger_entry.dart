import '../data/models/models.dart';
import 'category_dimension.dart';
import 'category_rules.dart';

/// 界面与统计共用的账本条目。
///
/// 与 [RawRecord] 的区别：多了稳定 id、归一化后的钱包/分类、
/// 以及第 8 点的「异常值」标记。统计层只认 [LedgerEntry]，
/// 这样落库、种子导入、将来阶段 2 的手工录入都汇到同一个模型。
class LedgerEntry {
  final int id;
  final String sourceTxnId;
  final DateTime occurredAt;
  final Direction direction;
  final int amountCents;
  final String merchant;
  final String productDesc;
  final String? paymentMethod;

  /// 账单渠道。默认 alipay 只是为了让领域层测试里的合成数据少写一个字段；
  /// 从数据库 / [fromRecords] 构造时都会显式传入真实值。
  final Source source;
  final bool isHuabei;
  final String walletId;
  final String categoryName;
  final bool excludedFromBaseline;
  final String? note;

  /// 改版 v3：三层分类（每层单选、可空 = 无）。
  final String? mainCategoryId;
  final String? subCategoryId;
  final String? methodId;

  /// 记账字段：用途（可无）、付款对象 / 转账人（可无）。
  final String? purpose;
  final String? counterparty;

  const LedgerEntry({
    required this.id,
    required this.sourceTxnId,
    required this.occurredAt,
    required this.direction,
    required this.amountCents,
    required this.merchant,
    required this.productDesc,
    this.paymentMethod,
    this.source = Source.alipay,
    this.isHuabei = false,
    required this.walletId,
    required this.categoryName,
    this.excludedFromBaseline = false,
    this.note,
    this.mainCategoryId,
    this.subCategoryId,
    this.methodId,
    this.purpose,
    this.counterparty,
  });

  /// 主类别名。用给定 [catalog] 解析 id；未命中（含「无」）返回空串。
  String mainCategoryName(CategoryDimCatalog catalog) =>
      catalog.byId(mainCategoryId)?.name ?? '';

  /// 副类别名。
  String subCategoryName(CategoryDimCatalog catalog) =>
      catalog.byId(subCategoryId)?.name ?? '';

  /// 支付方式名。
  String methodName(CategoryDimCatalog catalog) =>
      catalog.byId(methodId)?.name ?? '';

  /// 指定层的分类 id（供统计 / 筛选复用）。
  String? categoryIdFor(CategoryLayer layer) => switch (layer) {
        CategoryLayer.main => mainCategoryId,
        CategoryLayer.sub => subCategoryId,
        CategoryLayer.method => methodId,
      };

  /// 流水列表里的「渠道·付款方式」短标签。
  ///
  /// 早期只在花呗交易上显示「花呗」，非花呗不显示任何渠道信息，
  /// 真机上很容易被误读成「账本里只有花呗」。现在每笔都明确标注：
  /// `支付宝·花呗` / `支付宝·银行卡` / `微信·零钱`。
  String get channelLabel {
    final channel = switch (source) {
      Source.wechat => '微信',
      Source.alipay => '支付宝',
      Source.bank => '银行卡',
      Source.manual => '手动',
      Source.ocr => '截图',
      Source.voice => '语音',
    };
    final pm = paymentMethod ?? '';
    final method = pm.contains('花呗')
        ? '花呗'
        : (pm.contains('储蓄卡') || pm.contains('信用卡'))
            ? '银行卡'
            : pm.contains('零钱')
                ? '零钱'
                : pm.contains('余额')
                    ? '余额'
                    : '';
    return method.isEmpty ? channel : '$channel·$method';
  }

  /// 第 8 点：异常账目**完整保留在流水里**，只是不进统计基线。
  bool get inBaseline => !excludedFromBaseline;
  bool get countsAsExpense =>
      inBaseline && direction == Direction.expense;
  bool get countsAsIncome => inBaseline && direction == Direction.income;
  bool get countsAsRefund => inBaseline && direction == Direction.refund;
  bool get isNeutral =>
      direction == Direction.transfer || direction == Direction.repayment;

  /// 业务净支出口径：支出 − 退款。transfer / repayment 一律不计。
  int get signedExpenseCents {
    if (countsAsExpense) return amountCents;
    if (countsAsRefund) return -amountCents;
    return 0;
  }

  int get signedNetCents {
    if (countsAsIncome) return amountCents;
    return -signedExpenseCents;
  }

  String get dayKey => dateKey(occurredAt);
  String get monthKey => monthKeyOf(occurredAt);
  String get quarterKey => '${occurredAt.year}-Q${((occurredAt.month - 1) ~/ 3) + 1}';

  static String pad2(int n) => n.toString().padLeft(2, '0');
  static String dateKey(DateTime d) =>
      '${d.year}-${pad2(d.month)}-${pad2(d.day)}';
  static String monthKeyOf(DateTime d) => '${d.year}-${pad2(d.month)}';

  /// 把导入结果转成账本条目；按时间倒序后给稳定 id（阶段 3 尚未落库）。
  static List<LedgerEntry> fromRecords(Iterable<RawRecord> records) {
    final sorted = records.toList()
      ..sort((a, b) => b.occurredAt.compareTo(a.occurredAt));
    return [
      for (var i = 0; i < sorted.length; i++)
        _fromRecord(sorted[i], i + 1),
    ];
  }

  static LedgerEntry _fromRecord(RawRecord r, int id) => LedgerEntry(
        id: id,
        sourceTxnId: r.sourceTxnId,
        occurredAt: r.occurredAt,
        direction: r.direction,
        amountCents: r.amountCents,
        merchant: r.merchant.isEmpty ? '（未填商户）' : r.merchant,
        productDesc: r.productDesc,
        paymentMethod: r.paymentMethod,
        source: r.source,
        isHuabei: r.isHuabei,
        walletId: CategoryRules.walletIdFor(
          rawType: r.rawType,
          merchant: r.merchant,
          productDesc: r.productDesc,
        ),
        categoryName:
            CategoryRules.labelFor(r.rawType, r.merchant, r.productDesc),
        note: r.note,
      );
}

/// 日期 key 工具，UI 与统计共用，避免各写一套格式化。
DateTime dateFromKey(String key) {
  final p = key.split('-').map(int.parse).toList();
  return DateTime(p[0], p[1], p[2]);
}

String monthKeyFrom(DateTime d) => LedgerEntry.monthKeyOf(d);

DateTime monthStart(String monthKey) {
  final p = monthKey.split('-');
  return DateTime(int.parse(p[0]), int.parse(p[1]), 1);
}

int daysInMonth(int year, int month) {
  if (month == 12) return DateTime(year + 1, 1, 0).day;
  return DateTime(year, month + 1, 0).day;
}
