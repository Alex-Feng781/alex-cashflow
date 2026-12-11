import '../../core/app_defaults.dart';
import '../models/models.dart';
import 'alipay_adapter.dart';
import 'dedup.dart';
import 'types.dart';
import 'wechat_adapter.dart';

class ImportReport {
  final List<RawRecord> records;
  final List<String> warnings;
  final Map<String, int> perSource;
  final DedupResult dedup;
  final BillSourceScope scope;

  const ImportReport(
      this.records, this.warnings, this.perSource, this.dedup, this.scope);

  int get total => records.length;
  int get expenseCount => records.where((r) => r.direction.countsAsExpense).length;
  int get expenseCents => records
      .where((r) => r.direction.countsAsExpense)
      .fold(0, (a, b) => a + b.amountCents);
  int get linkedCount => dedup.crossChannelCount;
}

/// 导入编排：适配器选择 → 解析 → 归一化 → 去重对账。
///
/// **当前范围（2026-11-10 用户确认）**：启用支付宝「用于个人对账」CSV 与
/// 微信「用于个人对账」XLSX 两个渠道；银行卡适配器代码保留但**不注册**，
/// 也不做银行流水跨渠道去重。同渠道幂等始终保留，
/// 避免重复导入同一份账单产生重复账目。
/// 回退到单源：把 [AppDefaults.sourceScope] 改回 `alipayOnly` 即可。
///
/// 文件解码（xlsx/csv/zip/GBK/PDF）属于平台层，见 `platform_file_reader.dart`
/// 与 `tool/alipay_pdf_to_json.py`；本类只吃 [BillTable]，保持纯 Dart 可测。
class BillImporter {
  final List<BillAdapter> adapters;
  final Deduplicator deduplicator;
  final BillSourceScope scope;

  BillImporter({
    List<BillAdapter>? adapters,
    Deduplicator? deduplicator,
    BillSourceScope? scope,
  })  : scope = scope ?? AppDefaults.sourceScope,
        adapters = adapters ??
            _defaultAdapters(scope ?? AppDefaults.sourceScope),
        deduplicator = deduplicator ?? const Deduplicator();

  /// 多源只注册用户启用的两个渠道；银行卡适配器留着但不进默认链路，
  /// 避免「没要银行流水却悄悄吃进一份银行 CSV」。
  static List<BillAdapter> _defaultAdapters(BillSourceScope s) =>
      s == BillSourceScope.alipayOnly
          ? [AlipayTableAdapter()]
          : [WechatAdapter(), AlipayTableAdapter()];

  bool get crossChannelEnabled =>
      scope == BillSourceScope.multiSource &&
      AppDefaults.crossChannelDedupEnabled;

  String get _noAdapterMessage => scope == BillSourceScope.alipayOnly
      ? '未识别为支付宝「用于个人对账」账单。当前只启用支付宝 CSV；'
          '微信账单已停用（代码保留，可在 AppDefaults 恢复）'
      : '未匹配到账单适配器；当前支持支付宝「用于个人对账」CSV 与'
          '微信「用于个人对账」Excel，银行卡流水未启用';

  /// PDF 不作为运行时导入源：Dart 侧没有可靠的表格解析库，
  /// 且「交易流水证明」含实名与证件号。给出明确的可执行提示。
  static void guardFileName(String fileName) {
    if (fileName.toLowerCase().endsWith('.pdf')) {
      throw const UnsupportedFormatException(
        '检测到 PDF 账单。请在支付宝中重新选择「用于个人对账」导出 CSV/Excel；'
        '若只有证明材料 PDF，可用 tool/alipay_pdf_to_json.py 在开发期离线转换后导入 JSON。',
      );
    }
  }

  ImportReport importTable(BillTable table, {String fileName = ''}) {
    guardFileName(fileName);
    BillAdapter? chosen;
    for (final a in adapters) {
      if (a.canHandle(fileName, table)) {
        chosen = a;
        break;
      }
    }
    if (chosen == null) throw ParseException(_noAdapterMessage);
    return _finish(chosen.parse(table, fileName: fileName));
  }

  ImportReport importTables(Iterable<({String name, BillTable table})> files) {
    var all = ParseResult(records: []);
    for (final f in files) {
      guardFileName(f.name);
      BillAdapter? chosen;
      for (final a in adapters) {
        if (a.canHandle(f.name, f.table)) {
          chosen = a;
          break;
        }
      }
      if (chosen == null) {
        all = all + ParseResult(records: [], warnings: ['未识别文件: ${f.name}']);
        continue;
      }
      all = all + chosen.parse(f.table, fileName: f.name);
    }
    return _finish(all);
  }

  ImportReport _finish(ParseResult parsed) {
    final dedup = deduplicator.run(
      parsed.records,
      enableCrossChannel: crossChannelEnabled,
    );
    final perSource = <String, int>{};
    for (final r in dedup.kept) {
      perSource[r.source.code] = (perSource[r.source.code] ?? 0) + 1;
    }
    final warnings = [...parsed.warnings];
    if (dedup.duplicateCount > 0) {
      warnings.add('合并同渠道重复 ${dedup.duplicateCount} 笔');
    }
    if (dedup.crossChannelCount > 0) {
      warnings.add('跨渠道关联 ${dedup.crossChannelCount} 笔，银行侧不计第二条支出');
    }
    return ImportReport(dedup.kept, warnings, perSource, dedup, scope);
  }
}
