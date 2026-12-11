import '../importers/types.dart';

/// 极简 RFC4180 风格 CSV 解析（纯 Dart，可单元测试）。
///
/// 当前样本字段内没有逗号 / 引号 / 换行，但真实导出随时可能出现，
/// 所以这里一次做对：支持双引号包裹、`""` 转义、CRLF、字段内换行。
/// 说明区那些整行只有一个单元格的「-----」也原样保留，
/// 由 `Normalizer.findHeaderRow` 自己定位表头，不在这里猜格式。
List<List<String>> parseCsvRows(String text) {
  final rows = <List<String>>[];
  final row = <String>[];
  final buf = StringBuffer();
  var inQuotes = false;

  void endCell() {
    row.add(buf.toString());
    buf.clear();
  }

  void endRow() {
    endCell();
    rows.add(List<String>.unmodifiable(row));
    row.clear();
  }

  for (var i = 0; i < text.length; i++) {
    final ch = text.codeUnitAt(i);
    if (inQuotes) {
      if (ch == 0x22) {
        if (i + 1 < text.length && text.codeUnitAt(i + 1) == 0x22) {
          buf.write('"');
          i++;
        } else {
          inQuotes = false;
        }
      } else {
        buf.writeCharCode(ch);
      }
      continue;
    }
    if (ch == 0x22 && buf.isEmpty) {
      inQuotes = true;
    } else if (ch == 0x2C) {
      endCell();
    } else if (ch == 0x0A) {
      endRow();
    } else if (ch != 0x0D) {
      buf.writeCharCode(ch);
    }
  }
  if (buf.isNotEmpty || row.isNotEmpty || inQuotes) endRow();
  return rows;
}

/// 把 CSV 文本包成 [BillTable]，交给阶段 1 的支付宝适配器解析。
class CsvTable implements BillTable {
  @override
  final List<List<Object?>> rows;

  CsvTable(List<List<String>> decoded)
      : rows = decoded.map((r) => r.cast<Object?>()).toList();

  factory CsvTable.decode(String text) => CsvTable(parseCsvRows(text));
}
