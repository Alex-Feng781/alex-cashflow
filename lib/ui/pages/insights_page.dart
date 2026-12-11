import 'package:flutter/material.dart';

import '../../domain/category_dimension.dart';
import '../../domain/ledger_entry.dart';
import '../../domain/month_budget.dart';
import '../../domain/stats.dart';
import '../state.dart';
import '../theme.dart';
import '../widgets/amount.dart';
import '../widgets/charts.dart';
import '../widgets/page_header.dart';
import 'category_manage_page.dart';

/// 一级入口「分类」：三层分类双饼图（主类别 + 副类别），顶部「支出 / 收入」切换。
///
/// 2026-12-01 口径：
/// - 分类 = 三个正交维度（主类别 / 副类别 / 支付方式），每层单选、可空 = 无。
/// - 饼图只出**主类别、副类别**两张，支付方式不出图；两张各按全额计、互不相加。
/// - 该层为「无」→ 归「其他」桶。
/// - 虚拟信封（饮食 1500 / 购物 1000 额度卡）已删除，分类不再有额度概念。
class InsightsPage extends StatefulWidget {
  const InsightsPage({super.key});

  @override
  State<InsightsPage> createState() => _InsightsPageState();
}

class _InsightsPageState extends State<InsightsPage> {
  String? _month;
  bool _quarterly = false;

  /// true = 支出，false = 收入。
  bool _expense = true;

  @override
  Widget build(BuildContext context) {
    final c = LedgerScope.of(context);
    final entries = c.entries;
    final catalog = c.catalog;
    final month = _month ?? (entries.isEmpty
        ? LedgerEntry.monthKeyOf(DateTime.now())
        : entries.first.monthKey);
    final earliest = LedgerStats.earliestMonth(entries) ?? month;
    final latest = entries.isEmpty ? month : entries.first.monthKey;
    final anchor = DateTime.parse('$month-01');

    final monthEntries = LedgerStats.inMonth(entries, month).toList();
    final monthNet = LedgerStats.netExpenseCents(monthEntries);
    final cumulative = LedgerStats.cumulativeNetCents(entries);
    final budget = const MonthBudgetEngine().view(
      month: month,
      spentCents: monthNet,
      today: DateTime.now(),
    );
    final bars = _quarterly
        ? LedgerStats.quarterlyBars(entries, anchor: anchor, count: 4)
        : LedgerStats.monthlyBars(entries, anchor: anchor, count: 6);

    final direction =
        _expense ? CategoryDirection.expense : CategoryDirection.income;
    final mainSlices = LedgerStats.dimensionSlices(
      entries,
      layer: CategoryLayer.main,
      direction: direction,
      catalog: catalog,
      month: month,
    );
    final subSlices = LedgerStats.dimensionSlices(
      entries,
      layer: CategoryLayer.sub,
      direction: direction,
      catalog: catalog,
      month: month,
    );
    final mainTotal = mainSlices.fold<int>(0, (s, e) => s + e.cents);
    final subTotal = subSlices.fold<int>(0, (s, e) => s + e.cents);
    final centerLabel = _expense ? '净支出' : '收入';

    return Column(
      children: [
        PageHeader(
          '分类',
          subtitle: _expense ? '支出 · 主类别与副类别两张饼图' : '收入 · 主类别与副类别两张饼图',
          actions: [
            HeaderIconButton(
              icon: Icons.chevron_left_rounded,
              tooltip: '上一个月',
              onTap: month.compareTo(earliest) > 0
                  ? () => _step(month, -1)
                  : () {},
            ),
            HeaderIconButton(
              icon: Icons.chevron_right_rounded,
              tooltip: '下一个月',
              onTap: month.compareTo(latest) < 0 ? () => _step(month, 1) : () {},
            ),
            // 分类管理入口：数据层早就能增删改色，之前一直没画入口，
            // 用户反馈「找不到怎么加主类别 / 副类别 / 支付方式」。
            Padding(
              padding: const EdgeInsets.only(left: 6),
              child: TextButton(
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                      builder: (_) => const CategoryManagePage()),
                ),
                style: TextButton.styleFrom(
                  foregroundColor: AppColors.primary,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: const Text('管理',
                    style:
                        TextStyle(fontSize: 13, fontWeight: FontWeight.w700)),
              ),
            ),
          ],
        ),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
            children: [
              _ExpenseIncomeSwitch(
                expense: _expense,
                onChanged: (v) => setState(() => _expense = v),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Text('${anchor.year} 年 ${anchor.month} 月',
                      style: const TextStyle(
                          color: AppColors.ink,
                          fontSize: 17,
                          fontWeight: FontWeight.w700)),
                  const Spacer(),
                  Text(
                    _expense ? '本月净支出 ${yuanText(monthNet)}' : '本月收入 ${yuanText(monthIncome(monthEntries))}',
                    style: const TextStyle(
                        color: AppColors.inkSub, fontSize: 12),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              _BalanceCards(
                remainingCents: budget.remainingCents,
                cumulativeCents: cumulative,
              ),
              const SizedBox(height: 16),
              // 双饼图：主类别 + 副类别，各占一张卡。
              _DimensionCard(
                title: '主类别',
                hint: _expense ? '每笔支出的主类别' : '每笔收入的主类别',
                slices: mainSlices,
                totalCents: mainTotal,
                centerLabel: centerLabel,
              ),
              const SizedBox(height: 16),
              _DimensionCard(
                title: '副类别',
                hint: _expense ? '每笔支出的副类别' : '每笔收入的副类别',
                slices: subSlices,
                totalCents: subTotal,
                centerLabel: centerLabel,
              ),
              const SizedBox(height: 16),
              card(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SectionTitle(
                      _quarterly ? '季度趋势' : '月度趋势',
                      hint: '按业务净支出口径，空周期保留以便对比',
                      trailing: _PeriodSwitch(
                        quarterly: _quarterly,
                        onChanged: (v) => setState(() => _quarterly = v),
                      ),
                    ),
                    PeriodLineChart(bars: bars),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  int monthIncome(Iterable<LedgerEntry> entries) =>
      LedgerStats.incomeCents(entries);

  void _step(String month, int delta) {
    final p = month.split('-');
    final d = DateTime(int.parse(p[0]), int.parse(p[1]) + delta, 1);
    setState(() => _month = LedgerEntry.monthKeyOf(d));
  }
}

/// 支出 / 收入分段切换。
class _ExpenseIncomeSwitch extends StatelessWidget {
  final bool expense;
  final ValueChanged<bool> onChanged;
  const _ExpenseIncomeSwitch({required this.expense, required this.onChanged});

  @override
  Widget build(BuildContext context) => SegmentedButton<bool>(
        segments: const [
          ButtonSegment(value: true, label: Text('支出')),
          ButtonSegment(value: false, label: Text('收入')),
        ],
        selected: {expense},
        onSelectionChanged: (s) => onChanged(s.first),
        showSelectedIcon: false,
        style: SegmentedButton.styleFrom(
          backgroundColor: AppColors.surfaceAlt,
          selectedBackgroundColor: AppColors.primarySoft,
          selectedForegroundColor: AppColors.primary,
          foregroundColor: AppColors.inkSub,
          side: BorderSide.none,
          minimumSize: const Size(0, 40),
          textStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        ),
      );
}

/// 单张三层分类饼图卡：饼图 + 图例列表。
class _DimensionCard extends StatelessWidget {
  final String title;
  final String hint;
  final List<DimensionSlice> slices;
  final int totalCents;
  final String centerLabel;

  const _DimensionCard({
    required this.title,
    required this.hint,
    required this.slices,
    required this.totalCents,
    required this.centerLabel,
  });

  @override
  Widget build(BuildContext context) => card(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SectionTitle(title, hint: hint),
            DimensionDonutChart(
              slices: slices,
              totalCents: totalCents,
              centerLabel: centerLabel,
            ),
            const SizedBox(height: 8),
            if (slices.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 12),
                child: Center(
                  child: Text('本月还没有记录',
                      style: TextStyle(
                          color: AppColors.inkFaint, fontSize: 12.5)),
                ),
              )
            else
              for (final s in slices)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 5),
                  child: Row(
                    children: [
                      Container(
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(
                          color: Color(s.colorValue),
                          borderRadius: BorderRadius.circular(3),
                        ),
                      ),
                      const SizedBox(width: 9),
                      Text(s.name,
                          style: const TextStyle(
                              color: AppColors.ink, fontSize: 12.5)),
                      const Spacer(),
                      Text(
                        '${totalCents == 0 ? 0 : s.cents * 100 ~/ totalCents}%',
                        style: const TextStyle(
                            color: AppColors.inkSub, fontSize: 11.5),
                      ),
                      const SizedBox(width: 12),
                      AmountText(cents: s.cents, size: 13),
                    ],
                  ),
                ),
          ],
        ),
      );
}

class _PeriodSwitch extends StatelessWidget {
  final bool quarterly;
  final ValueChanged<bool> onChanged;
  const _PeriodSwitch({required this.quarterly, required this.onChanged});

  @override
  Widget build(BuildContext context) => SegmentedButton<bool>(
        segments: const [
          ButtonSegment(value: false, label: Text('月')),
          ButtonSegment(value: true, label: Text('季')),
        ],
        selected: {quarterly},
        onSelectionChanged: (s) => onChanged(s.first),
        showSelectedIcon: false,
        style: SegmentedButton.styleFrom(
          backgroundColor: AppColors.surfaceAlt,
          selectedBackgroundColor: AppColors.primarySoft,
          selectedForegroundColor: AppColors.primary,
          foregroundColor: AppColors.inkSub,
          side: BorderSide.none,
          padding: const EdgeInsets.symmetric(horizontal: 6),
          minimumSize: const Size(0, 32),
          textStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
        ),
      );
}

class _BalanceCards extends StatelessWidget {
  final int remainingCents;
  final int cumulativeCents;
  const _BalanceCards({
    required this.remainingCents,
    required this.cumulativeCents,
  });

  @override
  Widget build(BuildContext context) => Row(
        children: [
          Expanded(
            child: card(
              padding: const EdgeInsets.all(16),
              color: AppColors.primarySoft,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('这个月还有多少钱',
                      style: TextStyle(color: AppColors.inkSub, fontSize: 11.5)),
                  const SizedBox(height: 4),
                  const Text('剩余预算',
                      style: TextStyle(
                          color: AppColors.inkFaint, fontSize: 10.5)),
                  const SizedBox(height: 8),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      '${remainingCents < 0 ? '−' : ''}'
                      '${yuanText(remainingCents.abs())}',
                      style: TextStyle(
                          color: remainingCents < 0
                              ? AppColors.markRed
                              : AppColors.ink,
                          fontSize: 22,
                          fontWeight: FontWeight.w800),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: card(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('总生成结余',
                      style: TextStyle(color: AppColors.inkSub, fontSize: 11.5)),
                  const SizedBox(height: 4),
                  const Text('历史累计净结余',
                      style: TextStyle(
                          color: AppColors.inkFaint, fontSize: 10.5)),
                  const SizedBox(height: 8),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: AmountText(
                      cents: cumulativeCents,
                      isIncome: cumulativeCents >= 0,
                      size: 22,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      );
}
