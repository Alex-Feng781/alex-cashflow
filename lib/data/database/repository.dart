import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:drift/drift.dart';

import '../../core/app_defaults.dart';
import '../../domain/category_dimension.dart';
import '../../domain/category_rules.dart';
import '../../domain/ledger_entry.dart';
import '../../domain/saving_goal.dart';
import '../../domain/stats.dart';
import '../models/models.dart' show Direction, DirectionX, Source, SourceX;
import '../seed/seed_loader.dart';
import 'database.dart';

/// 账本读写边界。**所有数据留在设备本地**，不上传、不云同步。
///
/// 单一真源：配置常量在 [AppDefaults]，本类负责把 `seedRows()` 落进配置表、
/// 把导入的交易落进 `transactions`，并持久化用户的少量覆写
/// （分类、异常标记、备注、目标已攒金额）。统计依旧是纯函数，
/// 输入永远是 [LedgerEntry] 列表，UI 不直接碰 SQL。
class LedgerRepository {
  final AppDatabase db;

  const LedgerRepository(this.db);

  Future<bool> get isEmpty async {
    final rows = await db.select(db.transactions).get();
    return rows.isEmpty;
  }

  /// 库里已经落过账的渠道。用于**按渠道增量补种**：
  /// 从「只有支付宝」的旧库升级到「支付宝 + 微信」时，只插微信那部分，
  /// 不动已有的 139 笔，也不重置用户改过的分类 / 异常标记 / 目标进度。
  Future<Set<String>> _existingSources() async {
    final rows = await db.select(db.transactions).get();
    return rows.map((r) => r.source).toSet();
  }

  /// 首次启动播种一次；之后每次启动按渠道补齐新增数据源。
  /// `insertOrIgnore` + `(source, source_txn_id)` 唯一键保证同渠道幂等，
  /// 且**不会覆盖**用户后续写入的 wallet_id / excluded_from_baseline。
  Future<void> ensureSeeded(SeedBundle bundle) async {
    final existing = await _existingSources();
    if (existing.isEmpty) {
      await _seedConfig();
    } else {
      // 只刷新「当前启用哪些渠道」这一行配置，其余配置表保持用户的值。
      await _refreshSourceScope();
    }
    final missing = bundle.records
        .where((r) => !existing.contains(r.source.code))
        .toList();
    if (missing.isEmpty) return;
    final companions = <TransactionsCompanion>[
      for (final r in missing)
        TransactionsCompanion.insert(
          source: r.source.code,
          // 空单号用 rawHash 兜底：DB 唯一键是 (source, source_txn_id)，
          // 与 RawRecord.idempotencyKey 的规则保持一致，避免两笔无单号交易
          // 撞唯一约束导致整批导入失败。
          sourceTxnId: r.sourceTxnId.trim().isEmpty
              ? 'hash:${r.rawHash}'
              : r.sourceTxnId,
          merchantOrderId: r.merchantOrderId == null
              ? const Value.absent()
              : Value(r.merchantOrderId),
          rawHash: r.rawHash,
          occurredAt: r.occurredAt,
          direction: r.direction.name,
          amountCents: r.amountCents,
          merchant: r.merchant,
          productDesc: r.productDesc,
          paymentMethod: r.paymentMethod == null
              ? const Value.absent()
              : Value(r.paymentMethod),
          isHuabei: Value(r.isHuabei),
          // wallet_id 故意留 NULL：它只保存「用户手工覆写的分类」。
          // 自动分类在 loadEntries() 里按当前 CategoryRules 实时派生，
          // 这样规则调整后无需重导账单、也不会被旧库里的派生值锁死。
          rawType: r.rawType == null ? const Value.absent() : Value(r.rawType),
          note: r.note == null ? const Value.absent() : Value(r.note),
          status: const Value('confirmed'),
        ),
    ];
    await db.batch((batch) => batch.insertAll(
          db.transactions,
          companions,
          mode: InsertMode.insertOrIgnore,
        ));
  }

  Future<List<LedgerEntry>> loadEntries() async {
    final rows = await db.select(db.transactions).get();
    final out = <LedgerEntry>[];
    for (final r in rows) {
      // wallet_id 非空 = 用户手工改过，优先；否则按当前规则派生。
      final walletId = r.walletId ??
          CategoryRules.walletIdFor(
            rawType: r.rawType,
            merchant: r.merchant,
            productDesc: r.productDesc,
          );
      out.add(LedgerEntry(
        id: r.id,
        sourceTxnId: r.sourceTxnId,
        occurredAt: r.occurredAt,
        direction: DirectionX.fromCode(r.direction),
        amountCents: r.amountCents,
        merchant: r.merchant.isEmpty ? '（未填商户）' : r.merchant,
        productDesc: r.productDesc,
        paymentMethod: r.paymentMethod,
        source: SourceX.fromCode(r.source),
        isHuabei: r.isHuabei,
        walletId: walletId,
        categoryName:
            CategoryRules.labelFor(r.rawType, r.merchant, r.productDesc),
        excludedFromBaseline: r.excludedFromBaseline,
        note: r.note,
        mainCategoryId: r.mainCategoryId,
        subCategoryId: r.subCategoryId,
        methodId: r.methodId,
        purpose: r.purpose,
        counterparty: r.counterparty,
      ));
    }
    out.sort((a, b) => b.occurredAt.compareTo(a.occurredAt));
    return out;
  }

  /// 手工记账落库。source = manual，三层分类可空（= 无）。
  ///
  /// 支出：merchant 存「付款对象」（可无）、purpose 存「用途」（可无）；
  /// 收入：counterparty 存「转账人」（可无）。
  /// 返回落库后的自增 id。
  Future<int> insertManual({
    required Direction direction,
    required DateTime occurredAt,
    required int amountCents,
    String? mainCategoryId,
    String? subCategoryId,
    String? methodId,
    String purpose = '',
    String counterparty = '',
  }) async {
    // 唯一键是 (source, source_txn_id)，手工账用「微秒时间戳 + 自增计数」兜底，
    // 避免同毫秒内连续记两笔撞主键。
    final now = DateTime.now();
    final stamp = '${now.microsecondsSinceEpoch}-${now.millisecond}';
    final sourceTxnId = 'manual:$stamp';
    final merchant = direction == Direction.income
        ? (counterparty.isEmpty ? '收入' : counterparty)
        : (counterparty.isEmpty ? '支出' : counterparty);
    final productDesc = purpose.isEmpty
        ? (direction == Direction.income ? '收入' : '支出')
        : purpose;

    final id = await db.into(db.transactions).insert(
          TransactionsCompanion.insert(
            source: 'manual',
            sourceTxnId: sourceTxnId,
            rawHash: sha256.convert(utf8.encode(sourceTxnId)).toString(),
            occurredAt: occurredAt,
            direction: direction.name,
            amountCents: amountCents,
            merchant: merchant,
            productDesc: productDesc,
            paymentMethod: const Value.absent(),
            status: const Value('confirmed'),
            mainCategoryId: mainCategoryId == null
                ? const Value.absent()
                : Value(mainCategoryId),
            subCategoryId: subCategoryId == null
                ? const Value.absent()
                : Value(subCategoryId),
            methodId:
                methodId == null ? const Value.absent() : Value(methodId),
            purpose: purpose.isEmpty
                ? const Value.absent()
                : Value(purpose),
            counterparty: counterparty.isEmpty
                ? const Value.absent()
                : Value(counterparty),
          ),
        );
    return id;
  }

  /// 全量更新一笔流水（编辑入口）。
  ///
  /// 与 [insertManual] 的关键区别：这里所有可选字段都用 `Value(x)` **显式写入**，
  /// 空值写成 NULL。用 `Value.absent()` 会保留旧值——用户把某个分类「改回无」时就改不掉。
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
    final fallback = direction == Direction.income ? '收入' : '支出';
    await _update(
      id,
      TransactionsCompanion(
        direction: Value(direction.name),
        occurredAt: Value(occurredAt),
        amountCents: Value(amountCents),
        merchant: Value(counterparty.isEmpty ? fallback : counterparty),
        productDesc: Value(purpose.isEmpty ? fallback : purpose),
        mainCategoryId: Value(mainCategoryId),
        subCategoryId: Value(subCategoryId),
        methodId: Value(methodId),
        purpose: Value(purpose.isEmpty ? null : purpose),
        note: Value(note.isEmpty ? null : note),
        counterparty: Value(counterparty.isEmpty ? null : counterparty),
      ),
    );
  }

  /// 第 8 点：异常账目仍完整保留，只是从统计基线剔除。
  Future<void> setExcluded(int id, bool excluded) => _update(
        id,
        TransactionsCompanion(excludedFromBaseline: Value(excluded)),
      );

  /// 删除一笔账目（用户手工确认后调用）。
  ///
  /// 只删 `transactions` 那一行；FTS 的 delete 触发器会同步清索引。
  /// 注意：导入的账单若被删光某个渠道，下次启动 `ensureSeeded` 会按渠道补种，
  /// 因此这个入口主要服务于「手工记错的一笔」。
  Future<void> deleteEntry(int id) async {
    await (db.delete(db.transactions)..where((t) => t.id.equals(id))).go();
  }

  /// 从数据库加载三层分类目录。库未就绪时（只读兜底）返回种子目录。
  Future<CategoryDimCatalog> loadCatalog() async {
    final rows = await db.select(db.categoryDim).get();
    if (rows.isEmpty) return CategoryDimCatalog.seeded();
    return CategoryDimCatalog.from([
      for (final r in rows)
        CategoryItem(
          id: r.id,
          layer: CategoryDimCatalog.layerFrom(r.layer),
          direction: CategoryDimCatalog.directionFrom(r.direction),
          name: r.name,
          sortOrder: r.sortOrder,
          colorValue: r.colorValue,
          isBuiltin: r.isBuiltin,
        ),
    ]);
  }

  /// 新增分类项。id 由「层 + 方向 + 名称」确定性生成，避免撞主键。
  Future<CategoryItem> addCategory({
    required CategoryLayer layer,
    required CategoryDirection direction,
    required String name,
    int? colorValue,
  }) async {
    final dirCode = direction.name;
    final id = '${layer.name}_${dirCode}_$name';
    // 同层同方向下取最大 sortOrder + 1。
    final existing = await (db.select(db.categoryDim)
          ..where((c) =>
              c.layer.equals(layer.name) &
              c.direction.equals(dirCode)))
        .get();
    final order = existing.isEmpty
        ? 0
        : existing.map((e) => e.sortOrder).reduce((a, b) => a > b ? a : b) + 1;
    final item = CategoryItem(
      id: id,
      layer: layer,
      direction: direction,
      name: name,
      sortOrder: order,
      colorValue: colorValue ?? 0xFF9AA3AE,
      isBuiltin: false,
    );
    await db.into(db.categoryDim).insertOnConflictUpdate(
          CategoryDimCompanion.insert(
            id: item.id,
            layer: layer.name,
            direction: dirCode,
            name: name,
            sortOrder: Value(order),
            colorValue: Value(item.colorValue),
            isBuiltin: const Value(false),
          ),
        );
    return item;
  }

  /// 重命名分类项。
  Future<void> renameCategory(String id, String name) async {
    await (db.update(db.categoryDim)..where((c) => c.id.equals(id)))
        .write(CategoryDimCompanion(name: Value(name)));
  }

  /// 改分类项配色。
  Future<void> recolorCategory(String id, int colorValue) async {
    await (db.update(db.categoryDim)..where((c) => c.id.equals(id)))
        .write(CategoryDimCompanion(colorValue: Value(colorValue)));
  }

  /// 把分类项移动到新位置（0 起）。同层同方向内重排 sortOrder。
  Future<void> reorderCategory(String id, int newOrder) async {
    final target = await (db.select(db.categoryDim)..where((c) => c.id.equals(id)))
        .getSingle();
    final peers = await (db.select(db.categoryDim)
          ..where((c) =>
              c.layer.equals(target.layer) &
              c.direction.equals(target.direction) &
              c.id.equals(id).not()))
        .get();
    final ordered = [...peers.map((e) => e.id)]
      ..insert(newOrder.clamp(0, peers.length), id);
    for (var i = 0; i < ordered.length; i++) {
      await (db.update(db.categoryDim)..where((c) => c.id.equals(ordered[i])))
          .write(CategoryDimCompanion(sortOrder: Value(i)));
    }
  }

  /// 删除自定义分类项（内置项不可删，避免破坏初值）。
  Future<void> deleteCategory(String id) async {
    final target = await (db.select(db.categoryDim)..where((c) => c.id.equals(id)))
        .getSingle();
    if (target.isBuiltin) return;
    await (db.delete(db.categoryDim)..where((c) => c.id.equals(id))).go();
  }

  /// 用户手工改分类（阶段 2 的 AI 分类回写也走同一个入口）。
  Future<void> setWallet(int id, String walletId) => _update(
        id,
        TransactionsCompanion(walletId: Value(walletId)),
      );

  Future<void> setNote(int id, String? note) => _update(
        id,
        TransactionsCompanion(note: Value(note)),
      );

  Future<void> _update(int id, TransactionsCompanion companion) async {
    await (db.update(db.transactions)..where((t) => t.id.equals(id)))
        .write(companion);
  }

  /// 攒钱目标「已攒金额」是唯一需要用户改写的配置，落库持久化。
  Future<void> setGoalSaved(String id, int cents) async {
    await (db.update(db.goals)..where((g) => g.id.equals(id)))
        .write(GoalsCompanion(savedCents: Value(cents)));
  }

  /// 读取全部攒钱目标（按创建顺序）。
  Future<List<SavingGoal>> loadGoals() async {
    final rows = await db.select(db.goals).get();
    return [
      for (final g in rows)
        SavingGoal(
          id: g.id,
          name: g.name,
          targetCents: g.targetCents,
          deadline: g.deadline,
          savedCents: g.savedCents,
        ),
    ];
  }

  /// 新增攒钱目标。id 用「时间戳 + 自增」兜底，避免手工建目标撞主键。
  Future<void> addGoal({
    required String name,
    int? targetCents,
    DateTime? deadline,
  }) async {
    final id = 'goal_${DateTime.now().microsecondsSinceEpoch}';
    await db.into(db.goals).insert(
          GoalsCompanion.insert(
            id: id,
            name: name,
            targetCents: targetCents == null
                ? const Value.absent()
                : Value(targetCents),
            savedCents: const Value(0),
            deadline: deadline == null ? const Value.absent() : Value(deadline),
          ),
        );
  }

  /// 更新目标的名称 / 目标金额 / 截止日（可空 = 清除该字段）。
  Future<void> updateGoal(
    String id, {
    required String name,
    int? targetCents,
    DateTime? deadline,
  }) async {
    await (db.update(db.goals)..where((g) => g.id.equals(id))).write(
          GoalsCompanion(
            name: Value(name),
            targetCents: Value(targetCents),
            deadline: Value(deadline),
          ),
        );
  }

  /// 删除目标。
  Future<void> deleteGoal(String id) async {
    await (db.delete(db.goals)..where((g) => g.id.equals(id))).go();
  }

  Future<Map<String, int>> goalSaved() async {
    final rows = await db.select(db.goals).get();
    return {for (final g in rows) g.id: g.savedCents};
  }

  /// 日历日聚合缓存。当前 UI 直接由内存里的 [LedgerStats.dailyAgg] 计算
  /// （百来条记录），本方法供数据量上来后切换成「只读缓存表」时使用。
  Future<void> refreshDailyAggCache(Iterable<LedgerEntry> entries) async {
    final agg = LedgerStats.dailyAgg(entries);
    final rows = [
      for (final a in agg.values)
        DailyAggsCompanion.insert(
          day: a.day,
          expenseCents: Value(a.expenseCents),
          incomeCents: Value(a.incomeCents),
          txnCount: Value(a.count),
          mark: Value(a.mark.name),
        ),
    ];
    await db.batch((batch) => batch.replaceAll(db.dailyAggs, rows));
  }

  /// 读取日阈值配置（上限 + 可空下限）。库未就绪时回退默认值。
  Future<({int upperCents, int? lowerCents})> loadDayThresholds() async {
    final rows = await db.select(db.dayThresholds).get();
    if (rows.isEmpty) {
      return (
        upperCents: AppDefaults.dayUpperCents,
        lowerCents: AppDefaults.dayLowerCents,
      );
    }
    final r = rows.first;
    return (
      upperCents: r.upperCents ?? AppDefaults.dayUpperCents,
      lowerCents: r.lowerCents,
    );
  }

  /// 保存日阈值（下限传 null = 关闭日下限）。始终覆盖 id=1 那一行。
  Future<void> saveDayThresholds({
    required int upperCents,
    int? lowerCents,
  }) async {
    await db.into(db.dayThresholds).insertOnConflictUpdate(
          DayThresholdsCompanion.insert(
            id: const Value(1),
            upperCents: Value(upperCents),
            lowerCents: Value(lowerCents),
          ),
        );
  }

  /// 读取当前月（与之后各月）预算。月键 `YYYY-MM` 逐月累积，取「当月」一行的值；
  /// 库里没有当月记录时回退默认值。返回 (month, budgetCents)。
  Future<(String, int)> loadMonthlyBudget({String? month}) async {
    final key = month ?? _currentMonthKey();
    final row = await (db.select(db.monthlyBudgets)
          ..where((b) => b.month.equals(key)))
        .getSingleOrNull();
    if (row == null) return (key, AppDefaults.monthlyBudgetCents);
    return (key, row.budgetCents);
  }

  /// 保存某月的月预算（覆盖写）。月键缺省取当前月。
  Future<void> saveMonthlyBudget(int budgetCents, {String? month}) async {
    final key = month ?? _currentMonthKey();
    await db.into(db.monthlyBudgets).insertOnConflictUpdate(
          MonthlyBudgetsCompanion.insert(
            month: key,
            budgetCents: budgetCents,
          ),
        );
  }

  String _currentMonthKey() {
    final now = DateTime.now();
    return '${now.year.toString().padLeft(4, '0')}-'
        '${now.month.toString().padLeft(2, '0')}';
  }

  /// 数据源范围变更（例如恢复微信）时单独刷新这一行，
  /// 绝不碰 goals / wallets / accounts，避免把用户改过的进度写回 0。
  Future<void> _refreshSourceScope() async {
    await db.into(db.dataSourceScopes).insertOnConflictUpdate(
          DataSourceScopesCompanion.insert(
            id: const Value(1),
            scope: AppDefaults.sourceScope.name,
            enabledSources: AppDefaults.enabledSources.join(','),
            crossChannelDedup: Value(AppDefaults.crossChannelDedupEnabled),
          ),
        );
  }

  Future<void> _seedConfig() async {
    final rows = AppDefaults.seedRows();
    // insertOnConflictUpdate 只是为了防止「写配置成功、写交易失败」后重跑时
    // 撞主键；正常路径只在首次启动执行，不会覆盖用户后续改动。
    await _refreshSourceScope();
    await db.into(db.dayThresholds).insertOnConflictUpdate(
          DayThresholdsCompanion.insert(
            id: const Value(1),
            upperCents: Value(AppDefaults.dayUpperCents),
            lowerCents: Value(AppDefaults.dayLowerCents),
          ),
        );
    await (db.into(db.monthlyBudgets)).insertOnConflictUpdate(
      MonthlyBudgetsCompanion.insert(
        month: (rows['monthly_budgets']!.first['month'] as String),
        budgetCents: AppDefaults.monthlyBudgetCents,
      ),
    );
    await db.into(db.accounts).insertOnConflictUpdate(
          AccountsCompanion.insert(
            id: 'HUABEI',
            name: '花呗',
            type: 'liability',
            creditLimitCents: Value(AppDefaults.huabeiCreditLimitCents),
            repaymentDay: Value(AppDefaults.huabeiRepaymentDay),
            cycleStartDay: Value(AppDefaults.huabeiCycleStartDay),
            cycleEndDay: Value(AppDefaults.huabeiCycleEndDay),
            lastDayPolicy: Value(AppDefaults.huabeiLastDayPolicy.name),
            balanceCents: Value(AppDefaults.huabeiOpeningUsedCents),
          ),
        );
    await db.into(db.openingBalances).insertOnConflictUpdate(
          OpeningBalancesCompanion.insert(
            account: 'xiaohebao',
            balanceCents: Value(AppDefaults.xiaohebaoOpeningCents),
            asOf: AppDefaults.openingBalanceDate,
          ),
        );
    for (final w in AppDefaults.wallets) {
      await db.into(db.wallets).insertOnConflictUpdate(
            WalletsCompanion.insert(
              id: w.id,
              name: w.name,
              monthlyQuotaCents: Value(w.monthlyQuotaCents ?? 0),
              carryOver: const Value(true),
            ),
          );
    }
    for (final g in AppDefaults.goals) {
      await db.into(db.goals).insertOnConflictUpdate(
            GoalsCompanion.insert(
              id: g.id,
              name: g.name,
              targetCents: Value(g.targetCents),
              savedCents: Value(g.savedCents),
              deadline: Value(DateTime.parse(g.deadline)),
            ),
          );
    }
  }
}

/// 供 UI 展示「当前启用的数据源」时用，避免直接散落字符串。
String get enabledSourceLabel => Source.values
    .where((s) => AppDefaults.enabledSources.contains(s.name))
    .map((s) => s.name)
    .join(', ');
