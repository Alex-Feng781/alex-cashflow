import 'dart:convert';

import '../models/models.dart';
import 'normalizer.dart';
import 'types.dart';

/// 支付宝（含花呗）。同时支持：
///  - 「用于个人对账」导出的 CSV/Excel（推荐，GBK 编码）
///  - 开发期由 `tool/alipay_pdf_to_json.py` 从「交易流水证明」PDF 转出的脱敏表格
///
/// 两者列名基本一致，只是列顺序不同，故统一按列名映射。
class AlipayTableAdapter implements BillAdapter {
  @override
  Source get source => Source.alipay;

  static const _required = {'收/支', '交易订单号'};

  @override
  bool canHandle(String fileName, BillTable table) {
    final lower = fileName.toLowerCase();
    if (lower.contains('alipay') || lower.contains('支付宝')) return true;
    try {
      Normalizer.findHeaderRow(table, _required);
      return true;
    } on ParseException {
      return false;
    }
  }

  static Object? pick(List<Object?> row, Map<String, int> idx, List<String> names) {
    for (final n in names) {
      final v = Normalizer.cell(row, idx, n);
      if (v != null && Normalizer.clean(v).isNotEmpty) return v;
    }
    // PDF 表格的表头单元格可能带空格
    for (final entry in idx.entries) {
      if (names.any((n) => entry.key.replaceAll(' ', '').contains(n))) {
        return entry.value < row.length ? row[entry.value] : null;
      }
    }
    return null;
  }

  @override
  ParseResult parse(BillTable table, {String fileName = ''}) {
    final h = Normalizer.findHeaderRow(table, _required);
    final idx = Normalizer.headerIndex(table.rows[h]);
    final out = <RawRecord>[];
    final warnings = <String>[];

    for (var r = h + 1; r < table.rows.length; r++) {
      final row = table.rows[r];
      if (row.isEmpty || row.every((c) => Normalizer.clean(c).isEmpty)) continue;
      final time = pick(row, idx, ['交易时间']);
      final amount = pick(row, idx, ['金额', '金额(元)', '金额（元）']);
      final dirRaw = Normalizer.clean(pick(row, idx, ['收/支', '收支']));
      if (time == null || amount == null) continue;
      // 跳过跨列合并的说明行（如「交易时间段：...」）
      if (dirRaw.startsWith('交易时间段') || dirRaw.startsWith('交易类型')) continue;

      try {
        out.add(Normalizer.build(
          source: source,
          sourceTxnId: Normalizer.clean(pick(row, idx, ['交易订单号', '订单号'])),
          merchantOrderId: Normalizer.clean(pick(row, idx, ['商家订单号'])),
          rawTime: Normalizer.clean(time, joinWithSpace: true),
          rawAmount: Normalizer.clean(amount),
          rawDirection: dirRaw.replaceAll(' ', ''),
          merchant: Normalizer.clean(pick(row, idx, ['交易对方'])),
          productDesc: Normalizer.clean(pick(row, idx, ['商品说明', '商品'])),
          paymentMethod: Normalizer.clean(pick(row, idx, ['收/付款方式', '收付款方式', '支付方式'])),
          rawType: Normalizer.clean(pick(row, idx, ['交易分类', '交易类型'])),
          status: Normalizer.clean(pick(row, idx, ['交易状态', '当前状态'])),
          note: Normalizer.clean(pick(row, idx, ['备注'])),
          rawLine: row.map((c) => Normalizer.clean(c)).join('|'),
        ));
      } on Object catch (e) {
        warnings.add('第 ${r + 1} 行解析失败: $e');
      }
    }
    return ParseResult(records: out, warnings: warnings, stats: {
      'headerRow': h + 1,
      'parsed': out.length,
      'expense': out.where((e) => e.direction == Direction.expense).length,
      'income': out.where((e) => e.direction == Direction.income).length,
      'neutral': out.where((e) => e.direction.isNeutral).length,
      'huabei': out.where((e) => e.isHuabei).length,
      'repayment': out.where((e) => e.direction == Direction.repayment).length,
    });
  }
}

/// 开发期兜底：读取 PDF 离线转换出的脱敏 JSON（结构为 rows 二维数组）。
class AlipayJsonAdapter extends AlipayTableAdapter {
  ParseResult parseJson(String jsonText) {
    final decoded = json.decode(jsonText) as Map<String, dynamic>;
    final rows = (decoded['rows'] as List)
        .map((r) => (r as List).map((c) => c as Object?).toList())
        .cast<List<Object?>>()
        .toList();
    return parse(InMemoryTable(rows), fileName: 'alipay_normalized.json');
  }
}
