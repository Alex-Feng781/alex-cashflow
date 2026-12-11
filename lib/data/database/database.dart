import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'schema.dart';
import '../../domain/category_palette.dart';

part 'database.g.dart';

/// 本地账本数据库。**只在设备本地**，不上传、不云同步。
///
/// 阶段 1 只交了表定义；阶段 3 真正接上 drift：
///  - 建表时逐条执行 FTS5 DDL（trigram，中文子串检索可随时启用）
///  - 首次启动由 [LedgerRepository] 写入 seedRows + 种子交易
///  - 同渠道幂等靠 `UNIQUE(source, source_txn_id)`，重复导入用 upsert 覆盖
@DriftDatabase(tables: [
  Transactions,
  Accounts,
  Wallets,
  Categories,
  CategoryDim,
  DailyAggs,
  Goals,
  CategoryRules,
  DayThresholds,
  MonthlyBudgets,
  DataSourceScopes,
  OpeningBalances,
])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_open());

  /// 单元 / 集成测试可注入内存 executor；本阶段统计层是纯函数，暂未用到。
  AppDatabase.forTesting(super.executor);

  @override
  int get schemaVersion => 7;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          await m.createAll();
          for (final sql in fts5Statements) {
            await customStatement(sql);
          }
          // 全新安装走的是 onCreate 而不是 onUpgrade，不会命中下面的 from<3，
          // 所以这里必须自己播一次三层分类种子——否则新机器分类表是空的，
          // 记账页三层全是「无」。
          await _seedCategoryDim();
        },
        onUpgrade: (m, from, to) async {
          if (from < 2) {
            // v1 把「按规则自动派生的钱包」也写进了 wallet_id。真机覆盖安装时
            // 发现：分类规则改了，旧库里的派生值不会重算。v2 起 wallet_id
            // 只表示用户覆写，NULL 表示按当前 CategoryRules 派生，故清空旧值。
            // 用户还没有手工改分类的入口（阶段 2），此操作不会丢用户数据。
            await customStatement('UPDATE transactions SET wallet_id = NULL');
          }
          if (from < 3) {
            // 改版 v3：新增 category_dim 表并写三层分类种子。
            // （transactions 加列放到 from<4 统一用幂等方式补，见下。）
            await m.createTable(categoryDim);
            await _seedCategoryDim();
          }
          // 改版 v3 给 transactions 加了三层分类 + 用途 + 付款对象列，
          // 但 drift 的 onUpgrade 不会自动给已有表加新列（只有 onCreate 的
          // createAll 会建全表）。v3 的迁移漏了 ALTER，导致已升级到 v3 的库
          // 缺这些列（记账 insert 报「no column named main_category_id」）。
          // 这里统一用幂等方式补齐，兼容三种来源：全新库（createAll 已建，跳过）、
          // v2→v4、v3(缺列)→v4。
          await _ensureColumn('transactions', 'main_category_id', 'TEXT');
          await _ensureColumn('transactions', 'sub_category_id', 'TEXT');
          await _ensureColumn('transactions', 'method_id', 'TEXT');
          await _ensureColumn('transactions', 'purpose', 'TEXT');
          await _ensureColumn('transactions', 'counterparty', 'TEXT');
          // 改版 v3 把 goals.target_cents 从 NOT NULL 改成可空（纯存钱罐），
          // 但 SQLite 不支持直接改列可空性，需要重建表。旧库（v2/v3/v4/v5）的
          // goals 表若 target_cents / deadline 仍是 NOT NULL，插入 NULL 会报错。
          // 无条件重建（先备份行 → 重建 → 回填），兼容任何来源。
          await _rebuildGoalsIfNeeded();
          // 改版 v7：方向二「分类图标 · 卡片流」配色。内置分类的默认色
          // 换成低饱和调色板，让图标描色 / 饼图 / 色点统一到一套可辨色阶。
          if (from < 7) await _restyleBuiltinColors();
        },
        beforeOpen: (_) async {
          await customStatement('PRAGMA foreign_keys = ON');
        },
      );

  /// 幂等加列：先查 PRAGMA table_info 判断列是否已存在，不存在才 ALTER。
  /// 用于修复 v3 迁移漏加的 transactions 列（v3 库缺列但 schemaVersion 已是 3，
  /// 不会再触发 from<3；这里升到 v4 用幂等方式补齐）。
  Future<void> _ensureColumn(String table, String column, String type) async {
    final rows = await customSelect('PRAGMA table_info($table)').get();
    final exists = rows.any((r) => r.data['name'] == column);
    if (!exists) {
      await customStatement('ALTER TABLE $table ADD COLUMN $column $type');
    }
  }

  /// 重建 goals 表，确保 target_cents / deadline 可空。
  ///
  /// v2 的 goals 表 target_cents 是 NOT NULL，改版 v3 改成可空（纯存钱罐）。
  /// SQLite 不能直接 ALTER 改可空性，只能重建：先读出行数据 → 建新表 → 回填。
  /// 只在 onUpgrade 里执行一次（schemaVersion 变化时），不是每次启动，
  /// 故直接无条件重建即可，无需判断旧列是否 NOT NULL。
  Future<void> _rebuildGoalsIfNeeded() async {
    // 1) 备份现有行（种子目标的已攒金额；零基账本下都是 0，无损）。
    final rows = await customSelect('SELECT * FROM goals').get();

    // 2) 删旧表、建新表（target_cents / deadline 可空）。
    await customStatement('DROP TABLE goals');
    await customStatement('''
CREATE TABLE goals (
  id TEXT NOT NULL PRIMARY KEY,
  name TEXT NOT NULL,
  target_cents INTEGER,
  saved_cents INTEGER NOT NULL DEFAULT 0,
  deadline INTEGER,
  cover_asset TEXT
)''');

    // 3) 回填数据。
    for (final r in rows) {
      final d = r.data;
      await customStatement(
        'INSERT INTO goals (id, name, target_cents, saved_cents, deadline, cover_asset) '
        'VALUES (?, ?, ?, ?, ?, ?)',
        [
          d['id'],
          d['name'],
          d['target_cents'],
          d['saved_cents'],
          d['deadline'],
          d['cover_asset'],
        ],
      );
    }
  }

  /// 改版 v7：把内置分类的旧默认色换成 [CategoryPalette]。
  ///
  /// 判定条件是「当前颜色**仍等于**旧默认值」。用户如果在分类管理里自己改过
  /// 某个内置分类的颜色，就不该被一次换肤覆盖——所以只改没动过的那些。
  Future<void> _restyleBuiltinColors() async {
    const restyle = <String, (int oldColor, int newColor)>{
      'main_expense_饮食': (0xFF4C9A6F, CategoryPalette.food),
      'main_expense_购物': (0xFFE0A44A, CategoryPalette.shopping),
      'main_expense_交通': (0xFF5B8FD9, CategoryPalette.transport),
      'main_expense_住宿': (0xFFD97A93, CategoryPalette.lodging),
      'sub_expense_旅游': (0xFF5B8FD9, CategoryPalette.subTravel),
      'sub_expense_恋爱': (0xFFD97A93, CategoryPalette.subLove),
      'sub_expense_日常生活': (0xFF9AA3AE, CategoryPalette.subDaily),
      'main_income_奖学金': (0xFF4C9A6F, CategoryPalette.scholarship),
      'main_income_生活费': (0xFFE0A44A, CategoryPalette.allowance),
      'main_income_科研奖金': (0xFF5B8FD9, CategoryPalette.research),
      'sub_income_父母': (0xFF9AA3AE, CategoryPalette.subParent),
      'sub_income_学校': (0xFF4C9A6F, CategoryPalette.subSchool),
      'sub_income_课题组': (0xFFE0A44A, CategoryPalette.subLab),
      'sub_income_公司': (0xFF5B8FD9, CategoryPalette.subCompany),
      'sub_income_工资': (0xFFD97A93, CategoryPalette.subSalary),
      'method_both_微信': (0xFF4C9A6F, CategoryPalette.wechat),
      'method_both_支付宝': (0xFF5B8FD9, CategoryPalette.alipay),
    };
    for (final e in restyle.entries) {
      await customStatement(
        'UPDATE category_dim SET color_value = ? WHERE id = ? AND color_value = ?',
        [e.value.$2, e.key, e.value.$1],
      );
    }
  }

  /// 三层分类初值种子。旧库升级和新建库共用，保证 v3 迁移后三层可立即使用。
  Future<void> _seedCategoryDim() async {
    const dims = [
      // 支出主类别
      ('main', 'expense', '饮食', 0, CategoryPalette.food),
      ('main', 'expense', '购物', 1, CategoryPalette.shopping),
      ('main', 'expense', '交通', 2, CategoryPalette.transport),
      ('main', 'expense', '住宿', 3, CategoryPalette.lodging),
      // 支出副类别
      ('sub', 'expense', '旅游', 0, CategoryPalette.subTravel),
      ('sub', 'expense', '恋爱', 1, CategoryPalette.subLove),
      ('sub', 'expense', '日常生活', 2, CategoryPalette.subDaily),
      // 收入主类别
      ('main', 'income', '奖学金', 0, CategoryPalette.scholarship),
      ('main', 'income', '生活费', 1, CategoryPalette.allowance),
      ('main', 'income', '科研奖金', 2, CategoryPalette.research),
      // 收入副类别
      ('sub', 'income', '父母', 0, CategoryPalette.subParent),
      ('sub', 'income', '学校', 1, CategoryPalette.subSchool),
      ('sub', 'income', '课题组', 2, CategoryPalette.subLab),
      ('sub', 'income', '公司', 3, CategoryPalette.subCompany),
      ('sub', 'income', '工资', 4, CategoryPalette.subSalary),
      // 支付方式（收支共用，direction = both）
      ('method', 'both', '微信', 0, CategoryPalette.wechat),
      ('method', 'both', '支付宝', 1, CategoryPalette.alipay),
    ];
    for (final (layer, dir, name, order, color) in dims) {
      final id = '${layer}_${dir}_$name';
      await into(categoryDim).insertOnConflictUpdate(
        CategoryDimCompanion.insert(
          id: id,
          layer: layer,
          direction: dir,
          name: name,
          sortOrder: Value(order),
          colorValue: Value(color),
          isBuiltin: const Value(true),
        ),
      );
    }
  }
}

LazyDatabase _open() => LazyDatabase(() async {
      final dir = await getApplicationDocumentsDirectory();
      final file = File(p.join(dir.path, 'alex_cashflow.sqlite'));
      return NativeDatabase.createInBackground(file);
    });
