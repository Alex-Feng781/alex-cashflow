import 'package:flutter/widgets.dart';

import '../core/app_defaults.dart';
import '../data/database/database.dart';
import '../data/database/repository.dart';
import '../data/models/models.dart';
import '../data/seed/asset_seed.dart';
import '../data/seed/seed_loader.dart';
import '../domain/category_dimension.dart';
import '../domain/ledger_entry.dart';
import '../domain/saving_goal.dart';
import '../domain/stats.dart';

/// 全局账本状态。**不引入状态管理框架**，用 Flutter 自带的 ChangeNotifier
/// + InheritedNotifier 就够：3 个一级页面读同一份数据，改动点只有几处。
class LedgerController extends ChangeNotifier {
  List<LedgerEntry> entries = const [];
  List<SavingGoal> goals = const [];
  CategoryDimCatalog catalog = CategoryDimCatalog.seeded();

  /// 第 5 点：日阈值（可编辑）。`lowerCents == null` = 关闭日下限。
  int dayUpperCents = AppDefaults.dayUpperCents;
  int? dayLowerCents = AppDefaults.dayLowerCents;

  /// 第 7 点：月预算（可编辑），与日阈值完全独立。
  int monthlyBudgetCents = AppDefaults.monthlyBudgetCents;

  String? fatalError;
  String? warning;
  bool loading = true;
  bool get dbReady => warning == null && fatalError == null && !loading;

  LedgerRepository? _repo;

  Future<void> init() async {
    SeedBundle bundle;
    try {
      bundle = await loadSeedAsset();
    } on Object {
      // 对外分发的包不带账单资产；即使资产损坏也不该让 App 打不开。
      // 退化成空账本，用户照样能记第一笔。
      bundle = loadSeedFromTexts(const []);
    }

    // 先把种子转成内存账本：即使数据库在真机上打不开，界面也能正常展示，
    // 不会白屏。数据库只是「持久化用户覆写」的增强层。
    // 账本零基：起算日之前的账目留在库里但不进内存，界面与统计都从 0 开始。
    entries = LedgerStats.sinceDate(
      LedgerEntry.fromRecords(bundle.records),
      AppDefaults.ledgerStart,
    );
    goals = [
      for (final g in AppDefaults.goals)
        SavingGoal(
          id: g.id,
          name: g.name,
          targetCents: g.targetCents,
          deadline: DateTime.parse(g.deadline),
          savedCents: g.savedCents,
        ),
    ];

    try {
      final repo = LedgerRepository(AppDatabase());
      await repo.ensureSeeded(bundle);
      // 库里的旧账（2026-12-01 之前）不删，只是不读进内存。
      entries = LedgerStats.sinceDate(
        await repo.loadEntries(),
        AppDefaults.ledgerStart,
      );
      goals = await repo.loadGoals();
      catalog = await repo.loadCatalog();
      final th = await repo.loadDayThresholds();
      dayUpperCents = th.upperCents;
      dayLowerCents = th.lowerCents;
      monthlyBudgetCents = (await repo.loadMonthlyBudget()).$2;
      _repo = repo;
    } on Object catch (e) {
      warning = '本地数据库未就绪，已切到只读账本：$e';
    }

    loading = false;
    notifyListeners();
  }

  Future<void> setGoalSaved(String id, int cents) async {
    goals = [
      for (final g in goals)
        if (g.id == id)
          SavingGoal(
            id: g.id,
            name: g.name,
            targetCents: g.targetCents,
            deadline: g.deadline,
            savedCents: cents,
          )
        else
          g,
    ];
    notifyListeners();
    await _repo?.setGoalSaved(id, cents);
  }

  /// 新增攒钱目标（目标金额 / 截止日都可空）。
  Future<void> addGoal({
    required String name,
    int? targetCents,
    DateTime? deadline,
  }) async {
    if (_repo == null) return;
    await _repo!.addGoal(name: name, targetCents: targetCents, deadline: deadline);
    await _reloadGoals();
  }

  /// 更新目标名称 / 金额 / 截止日（传 null 表示清除该字段）。
  Future<void> updateGoal(
    String id, {
    required String name,
    int? targetCents,
    DateTime? deadline,
  }) async {
    if (_repo == null) return;
    await _repo!.updateGoal(id, name: name, targetCents: targetCents, deadline: deadline);
    await _reloadGoals();
  }

  /// 删除目标。
  Future<void> deleteGoal(String id) async {
    if (_repo == null) return;
    await _repo!.deleteGoal(id);
    await _reloadGoals();
  }

  Future<void> _reloadGoals() async {
    if (_repo == null) return;
    goals = await _repo!.loadGoals();
    notifyListeners();
  }

  /// 手工记一笔（支出/收入）。落库后重读账本与目录，保证饼图/搜索立即反映。
  Future<void> addManualEntry({
    required Direction direction,
    required DateTime occurredAt,
    required int amountCents,
    String? mainCategoryId,
    String? subCategoryId,
    String? methodId,
    String purpose = '',
    String counterparty = '',
  }) async {
    if (_repo == null) return;
    await _repo!.insertManual(
      direction: direction,
      occurredAt: occurredAt,
      amountCents: amountCents,
      mainCategoryId: mainCategoryId,
      subCategoryId: subCategoryId,
      methodId: methodId,
      purpose: purpose,
      counterparty: counterparty,
    );
    entries = LedgerStats.sinceDate(
      await _repo!.loadEntries(),
      AppDefaults.ledgerStart,
    );
    notifyListeners();
  }

  /// 编辑一笔已有流水（全量覆盖）。落库后重读 entries，列表与统计同步刷新。
  Future<void> updateEntry(
    int id, {
    required Direction direction,
    required DateTime occurredAt,
    required int amountCents,
    String? mainCategoryId,
    String? subCategoryId,
    String? methodId,
    String purpose = '',
    String note = '',
    String counterparty = '',
  }) async {
    if (_repo == null) return;
    await _repo!.updateEntry(
      id,
      direction: direction,
      occurredAt: occurredAt,
      amountCents: amountCents,
      mainCategoryId: mainCategoryId,
      subCategoryId: subCategoryId,
      methodId: methodId,
      purpose: purpose,
      note: note,
      counterparty: counterparty,
    );
    entries = LedgerStats.sinceDate(
      await _repo!.loadEntries(),
      AppDefaults.ledgerStart,
    );
    notifyListeners();
  }

  /// 更新日阈值（上限 + 可空下限）。落库后立即通知，日历标色随 engine 重算。
  Future<void> setDayThresholds({
    required int upperCents,
    int? lowerCents,
  }) async {
    dayUpperCents = upperCents;
    dayLowerCents = lowerCents;
    notifyListeners();
    await _repo?.saveDayThresholds(upperCents: upperCents, lowerCents: lowerCents);
  }

  /// 更新当前月预算。落库后立即通知，剩余预算条随即刷新。
  Future<void> setMonthlyBudget(int budgetCents) async {
    monthlyBudgetCents = budgetCents;
    notifyListeners();
    await _repo?.saveMonthlyBudget(budgetCents);
  }

  /// 新增分类项，成功后刷新内存目录。
  Future<void> addCategory({
    required CategoryLayer layer,
    required CategoryDirection direction,
    required String name,
    int? colorValue,
  }) async {
    if (_repo == null) return;
    await _repo!.addCategory(
      layer: layer,
      direction: direction,
      name: name,
      colorValue: colorValue,
    );
    await _reloadCatalog();
  }

  Future<void> renameCategory(String id, String name) async {
    if (_repo == null) return;
    await _repo!.renameCategory(id, name);
    await _reloadCatalog();
  }

  Future<void> recolorCategory(String id, int colorValue) async {
    if (_repo == null) return;
    await _repo!.recolorCategory(id, colorValue);
    await _reloadCatalog();
  }

  Future<void> reorderCategory(String id, int newOrder) async {
    if (_repo == null) return;
    await _repo!.reorderCategory(id, newOrder);
    await _reloadCatalog();
  }

  Future<void> deleteCategory(String id) async {
    if (_repo == null) return;
    await _repo!.deleteCategory(id);
    await _reloadCatalog();
  }

  Future<void> _reloadCatalog() async {
    if (_repo == null) return;
    catalog = await _repo!.loadCatalog();
    notifyListeners();
  }

  Future<void> toggleExcluded(LedgerEntry e) async {
    final next = !e.excludedFromBaseline;
    entries = [
      for (final x in entries)
        if (x.id == e.id) _copy(x, excluded: next) else x,
    ];
    notifyListeners();
    await _repo?.setExcluded(e.id, next);
  }

  /// 删除一笔账目。先从内存移除（界面立即消失），再落库。
  /// 只读兜底模式（`_repo == null`）下仍允许移除内存项，避免删不掉。
  Future<void> deleteEntry(LedgerEntry e) async {
    entries = [
      for (final x in entries)
        if (x.id != e.id) x,
    ];
    notifyListeners();
    await _repo?.deleteEntry(e.id);
  }

  LedgerEntry _copy(LedgerEntry e, {required bool excluded}) => LedgerEntry(
        id: e.id,
        sourceTxnId: e.sourceTxnId,
        occurredAt: e.occurredAt,
        direction: e.direction,
        amountCents: e.amountCents,
        merchant: e.merchant,
        productDesc: e.productDesc,
        paymentMethod: e.paymentMethod,
        source: e.source,
        isHuabei: e.isHuabei,
        walletId: e.walletId,
        categoryName: e.categoryName,
        excludedFromBaseline: excluded,
        note: e.note,
        mainCategoryId: e.mainCategoryId,
        subCategoryId: e.subCategoryId,
        methodId: e.methodId,
        purpose: e.purpose,
        counterparty: e.counterparty,
      );
}

/// 让任意子页面取到 [LedgerController]，并随 notify 自动重建。
class LedgerScope extends InheritedNotifier<LedgerController> {
  const LedgerScope({
    super.key,
    required LedgerController controller,
    required super.child,
  }) : super(notifier: controller);

  static LedgerController of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<LedgerScope>()!.notifier!;
}
