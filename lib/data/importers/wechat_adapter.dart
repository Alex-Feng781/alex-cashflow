import '../models/models.dart';
import 'normalizer.dart';
import 'types.dart';

/// 微信支付「用于个人对账」导出的 Excel/CSV。
///
/// 2026-11-10 用户先设为停用，真机核对后要求恢复「微信 + 支付宝一起统计」，
/// 本适配器已重新注册进 [BillImporter] 默认列表。
///
/// 实测结构：原始 XLSX 说明区 1–17 行（合并单元格、含昵称），第 18 行表头，
/// 129 笔明细。开发期由 `tool/export_wechat_seed.py` 转成 UTF-8 CSV 资产，
/// **说明区整段丢弃**，所以运行时资产的第 1 行就是表头；
/// 表头仍由扫描定位，不硬编码行号。
class WechatAdapter implements BillAdapter {
  static const requiredColumns = {'交易时间', '交易单号', '收/支', '金额(元)'};

  @override
  Source get source => Source.wechat;

  @override
  bool canHandle(String fileName, BillTable table) {
    final lower = fileName.toLowerCase();
    if (lower.contains('wechat') || lower.contains('微信')) return true;
    try {
      Normalizer.findHeaderRow(table, requiredColumns);
      return true;
    } on ParseException {
      return false;
    }
  }

  @override
  ParseResult parse(BillTable table, {String fileName = ''}) {
    final h = Normalizer.findHeaderRow(table, requiredColumns);
    final idx = Normalizer.headerIndex(table.rows[h]);
    final out = <RawRecord>[];
    final warnings = <String>[];

    for (var r = h + 1; r < table.rows.length; r++) {
      final row = table.rows[r];
      if (row.isEmpty || row.every((c) => Normalizer.clean(c).isEmpty)) continue;

      Object? get(String name) => Normalizer.cell(row, idx, name);
      final time = get('交易时间');
      final amount = get('金额(元)');
      if (time == null || amount == null) {
        warnings.add('第 ${r + 1} 行缺少时间或金额，已跳过');
        continue;
      }
      try {
        out.add(Normalizer.build(
          source: source,
          sourceTxnId: Normalizer.clean(get('交易单号')),
          merchantOrderId: Normalizer.clean(get('商户单号')),
          rawTime: time,
          rawAmount: amount,
          rawDirection: Normalizer.clean(get('收/支')),
          merchant: Normalizer.clean(get('交易对方')),
          productDesc: Normalizer.clean(get('商品')),
          paymentMethod: Normalizer.clean(get('支付方式')),
          rawType: Normalizer.clean(get('交易类型')),
          status: Normalizer.clean(get('当前状态')),
          note: Normalizer.clean(get('备注')),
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
      'refund': out.where((e) => e.direction == Direction.refund).length,
    });
  }
}
