// 阶段 1 数据库表定义（drift）。
// 首次构建需执行：`dart run build_runner build --delete-conflicting-outputs`
// 生成 database.g.dart；本文件本身不依赖生成产物。
//
// 设计要点：
//  - 金额一律 int 分；方向单独存，不用负数表达收支
//  - 花呗是负债账户，还款是 transfer，不产生第二条支出
//  - FTS5 用虚表 + 触发器（中文需自定义分词 / trigram，见 fts5Sql）
//  - daily_agg 是缓存表，日历与标色只读它，避免每次全表扫描
import 'package:drift/drift.dart';

class Transactions extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get source => text()(); // wechat / alipay / bank / manual / ocr / voice
  TextColumn get sourceTxnId => text()();
  TextColumn get merchantOrderId => text().nullable()();
  TextColumn get rawHash => text()();
  DateTimeColumn get occurredAt => dateTime()();
  DateTimeColumn get postedAt => dateTime().nullable()();
  TextColumn get direction => text()(); // expense/income/transfer/refund/repayment
  IntColumn get amountCents => integer()(); // 恒为正
  TextColumn get currency => text().withDefault(const Constant('CNY'))();
  TextColumn get merchant => text()();
  TextColumn get productDesc => text()();
  TextColumn get paymentMethod => text().nullable()();
  TextColumn get cardTail => text().nullable()();
  BoolColumn get isHuabei => boolean().withDefault(const Constant(false))();
  TextColumn get walletId => text().nullable()();
  TextColumn get categoryId => text().nullable()();
  TextColumn get accountId => text().nullable()();
  TextColumn get counterpartAccountId => text().nullable()();
  TextColumn get status => text().withDefault(const Constant('confirmed'))();
  TextColumn get rawType => text().nullable()();
  TextColumn get note => text().nullable()();
  TextColumn get tags => text().nullable()();

  // ── 改版 v3：三层分类（主类别 / 副类别 / 支付方式），每层单选、可空 = 无 ──
  TextColumn get mainCategoryId => text().nullable()();
  TextColumn get subCategoryId => text().nullable()();
  TextColumn get methodId => text().nullable()();

  // ── 记账字段：用途（可无）、付款对象 / 转账人（可无）──
  TextColumn get purpose => text().nullable()();
  TextColumn get counterparty => text().nullable()();
  BoolColumn get excludedFromBaseline =>
      boolean().withDefault(const Constant(false))(); // 第8点：异常值仍完整保留
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  @override
  List<Set<Column>> get uniqueKeys => [
        <Column>{source, sourceTxnId},
      ];

  @override
  List<String> get customConstraints => [
        // drift 生成的是 snake_case 列名；写驼峰会在建表时 SQL 报错。
        'CHECK (amount_cents >= 0)',
      ];
}

class Accounts extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get type => text()(); // asset / liability
  TextColumn get cardTail => text().nullable()();
  IntColumn get creditLimitCents => integer().nullable()();
  IntColumn get billDay => integer().nullable()();
  IntColumn get repaymentDay => integer().withDefault(const Constant(8))();

  // 花呗账单周期（每月 1~30 号，次月 8 号还款）。阶段 3 落库时对齐
  // AppDefaults.seedRows()['accounts']，避免 seed 写了表里没有的列。
  IntColumn get cycleStartDay => integer().withDefault(const Constant(1))();
  IntColumn get cycleEndDay => integer().withDefault(const Constant(30))();
  TextColumn get lastDayPolicy => text().withDefault(const Constant('nextCycle'))();

  IntColumn get balanceCents => integer().withDefault(const Constant(0))();
  @override
  Set<Column> get primaryKey => {id};
}

class Wallets extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  IntColumn get monthlyQuotaCents => integer().withDefault(const Constant(0))();
  BoolColumn get carryOver => boolean().withDefault(const Constant(true))();
  @override
  Set<Column> get primaryKey => {id};
}

class Categories extends Table {
  TextColumn get id => text()();
  TextColumn get walletId => text()(); // 钱包为一级，类别挂其下
  TextColumn get name => text()();
  TextColumn get parentId => text().nullable()();
  @override
  Set<Column> get primaryKey => {id};
}

/// 改版 v3：三个正交的分类维度（主类别 / 副类别 / 支付方式）。
///
/// 一笔账 = 主类别 ×1 + 副类别 ×1 + 支付方式 ×1，每层单选，三层都可为「无」。
/// 每层用 [layer] 区分、按 [direction] 分开（支出/收入各一套），
/// [sortOrder] 决定显示顺序，[colorValue] 是每层内的一个色系（饼图用）。
/// 用户可增删改（删不掉「无」这个空桶，但可以删自己建的自定义项）。
class CategoryDim extends Table {
  TextColumn get id => text()();
  TextColumn get layer => text()(); // main / sub / method
  TextColumn get direction => text()(); // expense / income / both（method 为 both）
  TextColumn get name => text()();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
  IntColumn get colorValue => integer().withDefault(const Constant(0xFF9AA3AE))();
  BoolColumn get isBuiltin => boolean().withDefault(const Constant(false))();
  @override
  Set<Column> get primaryKey => {id};
}

class DailyAggs extends Table {
  TextColumn get day => text()(); // YYYY-MM-DD
  IntColumn get expenseCents => integer().withDefault(const Constant(0))();
  IntColumn get incomeCents => integer().withDefault(const Constant(0))();
  IntColumn get txnCount => integer().withDefault(const Constant(0))();
  TextColumn get mark => text().withDefault(const Constant('none'))(); // red/blue/none
  BoolColumn get redAlertSent => boolean().withDefault(const Constant(false))();
  @override
  Set<Column> get primaryKey => {day};
}

class Goals extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();

  /// 改版 v3：目标金额可空（纯存钱罐，不显示进度条 / 百分比）。
  IntColumn get targetCents => integer().nullable()();
  IntColumn get savedCents => integer().withDefault(const Constant(0))();
  DateTimeColumn get deadline => dateTime().nullable()();
  TextColumn get coverAsset => text().nullable()();
  @override
  Set<Column> get primaryKey => {id};
}

class CategoryRules extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get keyword => text()();
  TextColumn get walletId => text()();
  TextColumn get categoryId => text()();
  IntColumn get hitCount => integer().withDefault(const Constant(0))();
}

/// 数据源范围（2026-11-10 收敛为只启用支付宝）。对齐 seedRows 的 data_source_scope。
class DataSourceScopes extends Table {
  IntColumn get id => integer()();
  TextColumn get scope => text()();
  TextColumn get enabledSources => text()();
  BoolColumn get crossChannelDedup => boolean().withDefault(const Constant(false))();
  @override
  Set<Column> get primaryKey => {id};
}

/// 期初资金（小荷包 / 目标已攒）。对齐 seedRows 的 opening_balances。
class OpeningBalances extends Table {
  TextColumn get account => text()();
  IntColumn get balanceCents => integer().withDefault(const Constant(0))();
  TextColumn get asOf => text()();
  @override
  Set<Column> get primaryKey => {account};
}

/// 第5点「日阈值」与第7点「月预算」是两套独立配置，互不联动。
class DayThresholds extends Table {
  IntColumn get id => integer().withDefault(const Constant(1))();
  IntColumn get upperCents => integer().nullable()();
  IntColumn get lowerCents => integer().nullable()();
  @override
  Set<Column> get primaryKey => {id};
}

class MonthlyBudgets extends Table {
  TextColumn get month => text()(); // YYYY-MM
  IntColumn get budgetCents => integer()();
  @override
  Set<Column> get primaryKey => {month};
}

/// FTS5 + 中文 trigram 兜底。三张触发器保证增删改同步索引。
///
/// 拆成**逐条**语句：drift 的 `customStatement` 一次只能执行一条，
/// 而触发器体内本身含分号，不能对整段 DDL 做 `split(';')`。
const List<String> fts5Statements = [
  '''
CREATE VIRTUAL TABLE IF NOT EXISTS txn_fts USING fts5(
  merchant, product_desc, note, tags,
  content='transactions', content_rowid='id',
  tokenize='trigram'
)''',
  '''
CREATE TRIGGER IF NOT EXISTS txn_ai AFTER INSERT ON transactions BEGIN
  INSERT INTO txn_fts(rowid, merchant, product_desc, note, tags)
  VALUES (new.id, new.merchant, new.product_desc, new.note, new.tags);
END''',
  '''
CREATE TRIGGER IF NOT EXISTS txn_ad AFTER DELETE ON transactions BEGIN
  INSERT INTO txn_fts(txn_fts, rowid, merchant, product_desc, note, tags)
  VALUES ('delete', old.id, old.merchant, old.product_desc, old.note, old.tags);
END''',
  '''
CREATE TRIGGER IF NOT EXISTS txn_au AFTER UPDATE ON transactions BEGIN
  INSERT INTO txn_fts(txn_fts, rowid, merchant, product_desc, note, tags)
  VALUES ('delete', old.id, old.merchant, old.product_desc, old.note, old.tags);
  INSERT INTO txn_fts(rowid, merchant, product_desc, note, tags)
  VALUES (new.id, new.merchant, new.product_desc, new.note, new.tags);
END''',
];

/// 供文档 / 诊断用的整段 DDL；运行时请逐条执行 [fts5Statements]。
String get fts5Sql => '${fts5Statements.join(';\n')};';
