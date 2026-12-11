import '../models/models.dart';
import '../../core/money.dart';
import 'types.dart';

/// 与平台无关的清洗与业务口径判定。所有 adapter 共用。
class Normalizer {
  const Normalizer._();

  /// 清除 PDF 抽取残留的控制字符，并还原单元格内折行。
  ///
  /// - 默认直接拼接 `\n`（单号 `...213\n67041` → 完整单号）
  /// - 时间字段用 [joinWithSpace]（`2026-11-07\n22:27:49` → `2026-11-07 22:27:49`）
  /// - `/` 在微信账单里表示空值
  static String clean(Object? v, {bool joinWithSpace = false}) {
    if (v == null) return '';
    var s = v.toString();
    s = s.replaceAll('\r', '');
    s = s.replaceAll(RegExp(r'[\x00-\x08\x0B\x0C\x0E-\x1F]'), '');
    s = s.replaceAll('\n', joinWithSpace ? ' ' : '');
    s = s.replaceAll(RegExp(r'[ \t]+'), ' ').trim();
    if (s == '/' || s == '-' || s == '—' || s == 'null') return '';
    return s;
  }

  /// 扫描表头行，而不是硬编码行号（微信是第 18 行，支付宝 PDF 是第 3 行）。
  static int findHeaderRow(BillTable table, Set<String> requiredColumns) {
    for (var i = 0; i < table.rows.length && i < 40; i++) {
      final cells = table.rows[i].map((e) => clean(e)).toSet();
      if (requiredColumns.every(cells.contains)) return i;
    }
    throw const ParseException('未找到表头行；文件可能不是账单明细');
  }

  static Map<String, int> headerIndex(List<Object?> headerRow) {
    final map = <String, int>{};
    for (var i = 0; i < headerRow.length; i++) {
      final key = clean(headerRow[i]);
      if (key.isNotEmpty) map[key] = i;
    }
    return map;
  }

  static Object? cell(List<Object?> row, Map<String, int> idx, String name) {
    final i = idx[name];
    if (i == null || i >= row.length) return null;
    return row[i];
  }

  static DateTime parseDate(Object? v) {
    if (v is DateTime) return v;
    final s = clean(v, joinWithSpace: true);
    final m = RegExp(
      r'(\d{4})[-/年](\d{1,2})[-/月](\d{1,2})(?:日)?[\sT]+(\d{1,2}):(\d{2})(?::(\d{2}))?',
    ).firstMatch(s);
    if (m != null) {
      return DateTime(
        int.parse(m.group(1)!),
        int.parse(m.group(2)!),
        int.parse(m.group(3)!),
        int.parse(m.group(4)!),
        int.parse(m.group(5)!),
        int.parse(m.group(6) ?? '0'),
      );
    }
    final d = RegExp(r'(\d{4})[-/年](\d{1,2})[-/月](\d{1,2})').firstMatch(s);
    if (d != null) {
      return DateTime(int.parse(d.group(1)!), int.parse(d.group(2)!),
          int.parse(d.group(3)!));
    }
    throw FormatException('无法解析时间: $v');
  }

  /// 平台标法 → 本项目业务口径。覆写优先级高于平台原值。
  ///
  /// 实证样本：支付宝把「小荷包转出到余额」标成收入（600 元），
  /// 若不覆写会虚增收入；「花呗主动还款」是不计收支的内部转账。
  static Direction resolveDirection({
    required String rawDirection,
    required String merchant,
    required String productDesc,
    required String rawType,
    required String status,
    required Source source,
  }) {
    final all = '$rawDirection|$merchant|$productDesc|$rawType|$status';

    if (all.contains('花呗主动还款') ||
        (all.contains('还款') && !all.contains('信用卡还款'))) {
      // 微信把「信用卡还款」列为中性交易，故意排除，落到后面的 transfer
      return Direction.repayment;
    }
    if (all.contains('退款') || status.contains('已退款')) {
      return Direction.refund;
    }
    // 注意：不能用裸「充值」判断划转。对账版 CSV 里有「话费充值 / 游戏充值」，
    // 那是真实消费支出；只有「零钱充值 / 账户充值」这类账户间划转才不计收支。
    if (all.contains('小荷包') ||
        all.contains('余额宝') ||
        all.contains('零钱通') ||
        all.contains('转出到余额') ||
        all.contains('提现') ||
        all.contains('零钱充值') ||
        all.contains('账户充值') ||
        all.contains('余额充值') ||
        all.contains('充值到余额') ||
        all.contains('理财通')) {
      return Direction.transfer;
    }

    final d = clean(rawDirection).replaceAll(' ', '');
    switch (d) {
      case '支出':
        return Direction.expense;
      case '收入':
        return Direction.income;
      case '不计收支':
      case '不计':
      case '中性交易':
      case '':
        return Direction.transfer;
      default:
        throw ParseException('未知收/支取值: "$rawDirection"');
    }
  }

  /// 卡尾号，如 `建设银行储蓄卡(1154)` → `1154`。用于跨渠道关联银行流水。
  static String? cardTail(String paymentMethod) {
    final m = RegExp(r'(\d{4})\s*\)').firstMatch(paymentMethod);
    return m?.group(1);
  }

  static bool isHuabei(String paymentMethod, String merchant) =>
      paymentMethod.contains('花呗') || merchant.trim() == '花呗';

  static RawRecord build({
    required Source source,
    required String sourceTxnId,
    required Object? rawTime,
    required Object? rawAmount,
    required String rawDirection,
    required String merchant,
    required String productDesc,
    required String paymentMethod,
    String? merchantOrderId,
    String rawType = '',
    String status = '',
    String? note,
    String rawLine = '',
  }) {
    final dir = resolveDirection(
      rawDirection: rawDirection,
      merchant: merchant,
      productDesc: productDesc,
      rawType: rawType,
      status: status,
      source: source,
    );
    return RawRecord(
      source: source,
      sourceTxnId: sourceTxnId,
      merchantOrderId: merchantOrderId?.isEmpty ?? true ? null : merchantOrderId,
      occurredAt: parseDate(rawTime),
      direction: dir,
      amountCents: Money.absCents(rawAmount),
      merchant: merchant,
      productDesc: productDesc,
      paymentMethod: paymentMethod.isEmpty ? null : paymentMethod,
      cardTail: cardTail(paymentMethod),
      isHuabei: isHuabei(paymentMethod, merchant),
      status: status.isEmpty ? null : status,
      rawType: rawType.isEmpty ? null : rawType,
      note: (note == null || note.isEmpty) ? null : note,
      rawLine: rawLine,
    );
  }
}
