import '../models/models.dart';
import 'normalizer.dart';
import 'types.dart';

/// ⚠️ 2026-11-10 起**未启用**：用户确认「不用银行流水去重」，因此不再需要
/// 银行卡样本，也不做跨渠道对账。本文件与 `dedup.dart` 的跨渠道逻辑保留但不接入
/// 默认链路；恢复方式见 `lib/core/app_defaults.dart` 的 `sourceScope`。
///
/// 银行卡流水列映射。各行列名差异极大，做成可配置；
/// 未提供真实样本前使用常见别名，导入时若匹配不上会给出明确 warning。
class BankColumnMap {
  final List<String> date;
  final List<String> amount;
  final List<String> merchant;
  final List<String> direction;
  final List<String> txnId;
  final List<String> method;
  final List<String> remark;

  const BankColumnMap({
    this.date = const ['交易日期', '交易时间', '记账日期', '日期'],
    this.amount = const ['交易金额', '发生额', '金额', '支出金额'],
    this.merchant = const ['交易对手', '商户名称', '摘要', '交易摘要'],
    this.direction = const ['收支标志', '收/支', '借贷标志', '方向'],
    this.txnId = const ['交易流水号', '交易单号', '流水号', '凭证号'],
    this.method = const ['账号', '卡号', '账户'],
    this.remark = const ['备注', '附言'],
  });
}

class BankAdapter implements BillAdapter {
  final BankColumnMap columns;
  BankAdapter([this.columns = const BankColumnMap()]);

  @override
  Source get source => Source.bank;

  @override
  bool canHandle(String fileName, BillTable table) {
    final lower = fileName.toLowerCase();
    return lower.contains('bank') || lower.contains('银行') || lower.contains('card');
  }

  @override
  ParseResult parse(BillTable table, {String fileName = ''}) {
    // 按别名定位表头行
    var h = -1;
    for (var i = 0; i < table.rows.length && i < 30; i++) {
      final names = table.rows[i].map((c) => Normalizer.clean(c)).toList();
      if (columns.date.any(names.contains) && columns.amount.any(names.contains)) {
        h = i;
        break;
      }
    }
    if (h < 0) {
      throw const ParseException(
          '银行流水未识别：请提供真实样本以校准列名，或在 BankColumnMap 中配置');
    }
    final idx = Normalizer.headerIndex(table.rows[h]);

    Object? pick(List<Object?> row, List<String> names) {
      for (final n in names) {
        final v = Normalizer.cell(row, idx, n);
        if (v != null && Normalizer.clean(v).isNotEmpty) return v;
      }
      return null;
    }

    final out = <RawRecord>[];
    final warnings = <String>[];
    for (var r = h + 1; r < table.rows.length; r++) {
      final row = table.rows[r];
      final time = pick(row, columns.date);
      final amount = pick(row, columns.amount);
      if (time == null || amount == null) continue;
      try {
        // 银行常以负号表示支出：这里统一按「收/支」列判定，负号只作兜底
        var dir = Normalizer.clean(pick(row, columns.direction));
        if (dir.isEmpty) {
          dir = Normalizer.clean(amount).startsWith('-') ? '支出' : '收入';
        }
        out.add(Normalizer.build(
          source: source,
          sourceTxnId: Normalizer.clean(pick(row, columns.txnId)),
          rawTime: time,
          rawAmount: amount,
          rawDirection: dir,
          merchant: Normalizer.clean(pick(row, columns.merchant)),
          productDesc: Normalizer.clean(pick(row, columns.remark)),
          paymentMethod: Normalizer.clean(pick(row, columns.method)),
          rawLine: row.map((c) => Normalizer.clean(c)).join('|'),
        ));
      } on Object catch (e) {
        warnings.add('第 ${r + 1} 行解析失败: $e');
      }
    }
    return ParseResult(records: out, warnings: warnings, stats: {
      'headerRow': h + 1,
      'parsed': out.length,
    });
  }
}
