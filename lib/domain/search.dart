import '../core/money.dart';
import '../data/models/models.dart';
import 'ledger_entry.dart';

/// 第 10 点搜索。纯 Dart 内存过滤，FTS5 虚表已建好但阶段 3 不接：
/// 单机自用、百来条记录，线性扫描足够且中文子串匹配比 trigram 更直觉。
/// 等账目上千条再切到 `txn_fts` 不迟，接口保持不变。
class TxnQuery {
  final String text;
  final String? walletId;
  final Direction? direction;
  final bool onlyHuabei;
  final String? month;

  /// 账单渠道筛选（支付宝 / 微信）；null = 全部渠道。
  final Source? source;

  /// 改版 v3：三层分类筛选（每层单选、可空 = 不限）。
  final String? mainCategoryId;
  final String? subCategoryId;
  final String? methodId;

  const TxnQuery({
    this.text = '',
    this.walletId,
    this.direction,
    this.onlyHuabei = false,
    this.month,
    this.source,
    this.mainCategoryId,
    this.subCategoryId,
    this.methodId,
  });

  bool get isEmpty =>
      text.trim().isEmpty &&
      walletId == null &&
      direction == null &&
      !onlyHuabei &&
      month == null &&
      source == null &&
      mainCategoryId == null &&
      subCategoryId == null &&
      methodId == null;

  TxnQuery copyWith({
    String? text,
    Object? walletId = _sentinel,
    Object? direction = _sentinel,
    bool? onlyHuabei,
    Object? month = _sentinel,
    Object? source = _sentinel,
    Object? mainCategoryId = _sentinel,
    Object? subCategoryId = _sentinel,
    Object? methodId = _sentinel,
  }) =>
      TxnQuery(
        text: text ?? this.text,
        walletId: identical(walletId, _sentinel)
            ? this.walletId
            : walletId as String?,
        direction: identical(direction, _sentinel)
            ? this.direction
            : direction as Direction?,
        onlyHuabei: onlyHuabei ?? this.onlyHuabei,
        month: identical(month, _sentinel) ? this.month : month as String?,
        source:
            identical(source, _sentinel) ? this.source : source as Source?,
        mainCategoryId: identical(mainCategoryId, _sentinel)
            ? this.mainCategoryId
            : mainCategoryId as String?,
        subCategoryId: identical(subCategoryId, _sentinel)
            ? this.subCategoryId
            : subCategoryId as String?,
        methodId: identical(methodId, _sentinel)
            ? this.methodId
            : methodId as String?,
      );

  static const Object _sentinel = Object();

  List<LedgerEntry> apply(Iterable<LedgerEntry> rows) {
    final q = text.trim().toLowerCase();
    return rows.where((e) {
      if (month != null && e.monthKey != month) return false;
      if (walletId != null && e.walletId != walletId) return false;
      if (direction != null && e.direction != direction) return false;
      if (source != null && e.source != source) return false;
      if (onlyHuabei && !e.isHuabei) return false;
      if (mainCategoryId != null && e.mainCategoryId != mainCategoryId) {
        return false;
      }
      if (subCategoryId != null && e.subCategoryId != subCategoryId) {
        return false;
      }
      if (methodId != null && e.methodId != methodId) return false;
      if (q.isEmpty) return true;
      return _haystack(e).contains(q);
    }).toList();
  }

  String _haystack(LedgerEntry e) => [
        e.merchant,
        e.productDesc,
        e.note ?? '',
        e.categoryName,
        e.paymentMethod ?? '',
        e.channelLabel, // 搜「微信」「支付宝」「花呗」也能命中
        Money.formatYuan(e.amountCents),
        e.dayKey,
      ].join(' ').toLowerCase();
}
