import '../models/models.dart';

/// 二维表抽象。文件解码（xlsx / csv / zip / GBK）属于平台层，adapter 只看表。
/// 这样核心解析逻辑是纯 Dart，不依赖 Flutter，可独立单元测试。
abstract class BillTable {
  List<List<Object?>> get rows;
}

class InMemoryTable implements BillTable {
  @override
  final List<List<Object?>> rows;
  InMemoryTable(this.rows);
}

class ParseResult {
  final List<RawRecord> records;
  final List<String> warnings;
  final Map<String, int> stats;

  ParseResult({
    required this.records,
    List<String>? warnings,
    Map<String, int>? stats,
  })  : warnings = warnings ?? [],
        stats = stats ?? {};

  ParseResult operator +(ParseResult other) => ParseResult(
        records: [...records, ...other.records],
        warnings: [...warnings, ...other.warnings],
        stats: _mergeStats(stats, other.stats),
      );

  static Map<String, int> _mergeStats(Map<String, int> a, Map<String, int> b) {
    final out = {...a};
    b.forEach((k, v) => out[k] = (out[k] ?? 0) + v);
    return out;
  }
}

abstract class BillAdapter {
  Source get source;

  /// 由文件名/内容嗅探决定，避免用户手动选渠道。
  bool canHandle(String fileName, BillTable table);

  ParseResult parse(BillTable table, {String fileName = ''});
}

class UnsupportedFormatException implements Exception {
  final String message;
  const UnsupportedFormatException(this.message);
  @override
  String toString() => 'UnsupportedFormatException: $message';
}

class ParseException implements Exception {
  final String message;
  const ParseException(this.message);
  @override
  String toString() => 'ParseException: $message';
}
