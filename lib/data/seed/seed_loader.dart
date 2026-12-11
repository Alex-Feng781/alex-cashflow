import '../importers/importer.dart';
import '../importers/types.dart' show BillTable;
import '../models/models.dart';
import 'csv_table.dart';

/// 首次启动加载的示例/初始账本。
///
/// 阶段 2 的「文件选择器 + GBK 运行时解码 / xlsx 解码」尚未开工，
/// 所以阶段 3 先把 `tool/export_seed_assets.py`（支付宝 GBK→UTF-8）与
/// `tool/export_wechat_seed.py`（微信 XLSX→UTF-8）生成的脱敏资产，
/// 喂给**同一条** `BillImporter` → `WechatAdapter` / `AlipayTableAdapter`
/// 链路。两个渠道的归一化、方向覆写、同渠道幂等规则完全一致，
/// 不存在两套解析口径。
class SeedBundle {
  final List<RawRecord> records;
  final ImportReport report;

  const SeedBundle(this.records, this.report);

  int get total => records.length;
  List<String> get warnings => report.warnings;

  /// 按渠道统计笔数，供 UI 显示「支付宝 139 笔 · 微信 129 笔」。
  Map<String, int> get perSource => report.perSource;
}

/// 单份资产（保留给单元测试与单源回退场景用）。
/// 默认按支付宝解析；微信资产请显式传 [fileName] = `wechat_reconcile.csv`。
SeedBundle loadSeedFromText(String text,
        {String fileName = 'alipay_reconcile.csv'}) =>
    loadSeedFromTexts([(name: fileName, text: text)]);

/// 多份资产一起导入：文件名决定适配器选择，务必带 `alipay` / `wechat`。
SeedBundle loadSeedFromTexts(List<({String name, String text})> files) {
  final tables = <({String name, BillTable table})>[
    for (final f in files) (name: f.name, table: CsvTable.decode(f.text)),
  ];
  final report = BillImporter().importTables(tables);
  return SeedBundle(report.records, report);
}
