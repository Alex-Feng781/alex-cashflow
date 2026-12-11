/// 用户配置初值（2026-11-09 给第一批，2026-11-10 补齐并收敛数据源范围）。
///
/// 纯 Dart、不依赖 Flutter / drift，可独立单元测试。
/// 金额一律 `int` 分，禁止 double；日期一律 `YYYY-MM-DD` 字符串，避免时区歧义。
/// 阶段 3 接入数据库时按 [seedRows] 写入，列名以 schema.dart 为准再对齐。
library;

/// 数据源范围。
///
/// 2026-11-10 用户先确认「只关注支付宝」，随后在真机核对时要求
/// **把微信账单也一起统计**，因此当前口径为 [multiSource]：
/// 支付宝「用于个人对账」CSV + 微信「用于个人对账」XLSX（开发期转 UTF-8 资产）。
/// 银行卡流水仍不导入、不索取样本；[alipayOnly] 保留为回退开关，代码不删。
enum BillSourceScope { alipayOnly, multiSource }

/// 花呗周期最后一天（31 号）的归属策略。
///
/// 用户口径是「每月 1 号到 30 号一个周期」，但大月有 31 号：
/// [nextCycle] 把 31 号顺延进下个周期（字面遵循用户口径，当前默认）；
/// [extendCurrent] 把 31 号并入本期（等价于「自然月 1 号到月末」）。
/// 待用户确认后可只改 [AppDefaults.huabeiLastDayPolicy] 一处。
enum HuabeiLastDayPolicy { nextCycle, extendCurrent }

/// 一个花呗账单周期：某月 1 号 ~ 30 号（不足 30 天的月份取月末），
/// 还款日为该周期**次月 8 号**。
class HuabeiCycle {
  final int year;
  final int month;
  const HuabeiCycle(this.year, this.month);

  /// 周期标识，如 `2026-11`。
  String get id =>
      '${year.toString().padLeft(4, '0')}-${month.toString().padLeft(2, '0')}';

  DateTime get start => DateTime(year, month, 1);

  /// 2 月没有 30 号，取当月最后一天；避免 DateTime 越界自动进位到 3 月。
  DateTime get end {
    final last = _daysInMonth(year, month);
    final day = last < 30 ? last : 30;
    return DateTime(year, month, day, 23, 59, 59, 999);
  }

  /// 次月 8 号（手写进位，不依赖 DateTime 的越界规范化行为）。
  DateTime get repaymentDate {
    var y = year;
    var m = month + 1;
    if (m > 12) {
      m = 1;
      y += 1;
    }
    return DateTime(y, m, AppDefaults.huabeiRepaymentDay);
  }

  /// 把一笔交易时间归到账单周期。
  static HuabeiCycle of(
    DateTime date, {
    HuabeiLastDayPolicy policy = AppDefaults.huabeiLastDayPolicy,
  }) {
    final endDay = AppDefaults.huabeiCycleEndDay;
    if (date.day > endDay && policy == HuabeiLastDayPolicy.nextCycle) {
      var y = date.year;
      var m = date.month + 1;
      if (m > 12) {
        m = 1;
        y += 1;
      }
      return HuabeiCycle(y, m);
    }
    return HuabeiCycle(date.year, date.month);
  }

  static int _daysInMonth(int y, int m) {
    const days = [31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31];
    if (m == 2 && (y % 4 == 0 && (y % 100 != 0 || y % 400 == 0))) return 29;
    return days[m - 1];
  }
}

/// 第 9 点：虚拟信封钱包。`monthlyQuotaCents == null` 表示暂不设置月额度。
class WalletDefault {
  final String id;
  final String name;
  final int? monthlyQuotaCents;
  const WalletDefault(this.id, this.name, this.monthlyQuotaCents);
}

/// 第 2 点：攒钱目标。`savedCents` 为初始已攒（用户 2026-11-10 确认为 0）。
class GoalDefault {
  final String id;
  final String name;
  final int targetCents;
  final String deadline;
  final int savedCents;
  const GoalDefault({
    required this.id,
    required this.name,
    required this.targetCents,
    required this.deadline,
    this.savedCents = 0,
  });
}

class AppDefaults {
  const AppDefaults._();

  // ── 数据源范围（2026-11-10 用户最终确认：支付宝 + 微信）──────────────
  /// 两个渠道都进账本，各自单号空间独立、互不干扰。
  /// 同渠道幂等（raw_hash / 交易单号）始终保留，否则重复导入会重复记账。
  static const BillSourceScope sourceScope = BillSourceScope.multiSource;
  static const List<String> enabledSources = ['alipay', 'wechat'];

  /// 跨渠道去重针对的是「银行流水 vs 支付账单」这对重复关系。
  /// 用户仍然不要银行流水，样本里也没有 Source.bank 记录，
  /// 因此这个开关保持关闭：支付宝与微信之间不会互相误删账目。
  /// 将来若真要接银行流水，把它改回 true 并注册 BankAdapter 即可。
  static const bool crossChannelDedupEnabled = false;
  static const List<String> retiredSources = ['bank'];

  // ── 账本零基（2026-12-01 用户口径）──────────────────────────────────
  /// 对外分发版（`-Public` 构建）置 true。
  ///
  /// 零基起算日是**个人口径**：本人库里躺着 268 笔历史账，要假装看不见。
  /// 别人的库是空的，再套一个起算日只会带来一个坑——补记 12 月 1 日之前的账
  /// 会被 `sinceDate` 静默过滤掉，看不见也不报错。所以公版不设起算日。
  static const bool publicBuild = bool.fromEnvironment('PUBLIC_BUILD');

  /// 从这里起算新账本（仅个人版）。此前的 268 笔（支付宝 139 + 微信 129）
  /// **保留在数据库里但不显示、不参与统计**；
  /// 流水 / 日历 / 搜索 / 饼图 / 结余全部从 0 开始。
  static final DateTime ledgerStart =
      publicBuild ? DateTime(2000, 1, 1) : DateTime(2026, 12, 1);

  // ── 第 5 点：日阈值（只决定日历标红 / 标蓝，与月预算完全独立）──────────
  /// 100 元，超出标红。
  ///
  /// 原口径是给本人定的 55 元；对外分发要用一个「不至于天天爆红」的中性值。
  /// 你自己的机器上把它改成 55 即可——改动落在库里，不会被这里再覆盖一次。
  static const int dayUpperCents = 10000;
  /// 20 元，低于仅标蓝（不表扬、不预警）。
  /// 保留可空类型：`null` = 不设日下限，供 App 设置页关闭下限用。
  // ignore: unnecessary_nullable_for_final_variable_declarations
  static const int? dayLowerCents = 2000;
  static const int consecutiveRedDays = 3; // 连续 3 天红只提醒一次

  // ── 第 7 点：月预算（只算剩余预算 / 日均可用，不参与任何日历标色）──────
  static const int monthlyBudgetCents = 200000; // 2000 元
  static const String initialBudgetMonth = '2026-11';

  /// 第 5 点与第 7 点是两套独立系统；钱包额度也不与月预算联动。
  /// 用户给的钱包额度合计 2500 元 > 月预算 2000 元，是有意为之，不做求和校验。
  static const bool walletQuotaLinkedToBudget = false;

  // ── 花呗：负债账户，不分期、每月账单全额一次还清 ──────────────────────
  static const int huabeiCreditLimitCents = 40000; // 总额度 400 元
  static const int huabeiOpeningUsedCents = 7246; // 2026-11-09 已用 72.46 元
  static const String huabeiSnapshotDate = '2026-11-09';
  // 已用 72.46 与真实账单交叉验证一致：对账版 CSV 中 2026-11 月花呗支出
  // 共 6 笔、合计 72.46 元（见 analysis/VERIFY_RESULT.json）。
  static int get huabeiAvailableCents =>
      huabeiCreditLimitCents - huabeiOpeningUsedCents; // 32754 = 327.54 元

  /// 账单周期：每月 1 号 ~ 30 号（小月取月末），次月 8 号还款。
  /// 上月应还 = 该周期内花呗消费 − 退款；不建分期 / 最低还款模型。
  static const int huabeiCycleStartDay = 1;
  static const int huabeiCycleEndDay = 30;
  static const int huabeiRepaymentDay = 8;
  static const HuabeiLastDayPolicy huabeiLastDayPolicy =
      HuabeiLastDayPolicy.nextCycle; // 31 号顺延到下期，待用户确认

  // ── 第 2 点：资金期初（2026-11-10 用户确认为 0）────────────────────────
  static const int goalOpeningSavedCents = 0; // 两个目标已攒金额均为 0
  static const int xiaohebaoOpeningCents = 0; // 小荷包期初余额 0
  static const String openingBalanceDate = '2026-11-10';

  // ── 第 9 点：四个虚拟信封钱包 ────────────────────────────────────────
  // 「买衣服」按用户最新口径升级为「购物类」，覆盖服饰、日用百货等。
  static const List<WalletDefault> wallets = [
    WalletDefault('food', '饮食', 150000), // 1500 元/月
    WalletDefault('shopping', '购物', 100000), // 1000 元/月
    WalletDefault('travel', '旅游', null), // 暂不设月额度
    WalletDefault('love', '恋爱', null), // 暂不设月额度
  ];

  // ── 第 2 点：攒钱目标 ────────────────────────────────────────────────
  /// 对外分发版不预置任何目标。
  ///
  /// 目标是最私人的一栏：打开 App 看到别人的「2027 上海 Major 2000 元」很怪。
  /// 首启为空，用户在目标页自己加。原口径的两个目标（2027 上海 Major / 北京旅游）
  /// 已经落在你自己的库里，不依赖这里。
  static const List<GoalDefault> goals = [];

  // ── 设计上下文（impeccable 三项，已全部确认）─────────────────────────
  static const String persona = '大学生本人';
  static const String scenario = '日常';
  static const List<String> topTasks = [
    '看每一笔账单',
    '关注分类汇总',
    '看攒钱目标',
  ];
  static const String uiTone = '积极向上 + 简约';

  /// 阶段 3 入库用的 seed 数据。键 = 表名，值 = 行（列名以 schema.dart 为准）。
  static Map<String, List<Map<String, Object?>>> seedRows() {
    return <String, List<Map<String, Object?>>>{
      'data_source_scope': <Map<String, Object?>>[
        <String, Object?>{
          'id': 1,
          'scope': sourceScope.name,
          'enabled_sources': enabledSources.join(','),
          'cross_channel_dedup': crossChannelDedupEnabled ? 1 : 0,
        },
      ],
      'day_thresholds': <Map<String, Object?>>[
        <String, Object?>{
          'id': 1,
          'upper_cents': dayUpperCents,
          'lower_cents': dayLowerCents,
        },
      ],
      'monthly_budgets': <Map<String, Object?>>[
        <String, Object?>{
          'month': initialBudgetMonth,
          'budget_cents': monthlyBudgetCents,
        },
      ],
      'accounts': <Map<String, Object?>>[
        <String, Object?>{
          'id': 'HUABEI',
          'name': '花呗',
          'type': 'liability',
          'credit_limit_cents': huabeiCreditLimitCents,
          'cycle_start_day': huabeiCycleStartDay,
          'cycle_end_day': huabeiCycleEndDay,
          'last_day_policy': huabeiLastDayPolicy.name,
          'repayment_day': huabeiRepaymentDay,
          'balance_cents': huabeiOpeningUsedCents,
        },
      ],
      'opening_balances': <Map<String, Object?>>[
        <String, Object?>{
          'account': 'xiaohebao',
          'balance_cents': xiaohebaoOpeningCents,
          'as_of': openingBalanceDate,
        },
      ],
      'wallets': <Map<String, Object?>>[
        for (final w in wallets)
          <String, Object?>{
            'id': w.id,
            'name': w.name,
            'monthly_quota_cents': w.monthlyQuotaCents ?? 0, // 0 = 未设额度
            'carry_over': true,
          },
      ],
      'goals': <Map<String, Object?>>[
        for (final g in goals)
          <String, Object?>{
            'id': g.id,
            'name': g.name,
            'target_cents': g.targetCents,
            'saved_cents': g.savedCents,
            'deadline': g.deadline,
            'cover_asset': null,
          },
      ],
    };
  }
}
