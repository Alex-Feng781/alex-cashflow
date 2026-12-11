import 'package:flutter/material.dart';

import '../../core/app_defaults.dart';
import '../../data/models/models.dart';
import '../../domain/day_threshold.dart';
import '../../domain/ledger_entry.dart';
import '../../domain/month_budget.dart';
import '../../domain/stats.dart';
import '../state.dart';
import '../theme.dart';
import '../widgets/amount.dart';
import '../widgets/page_header.dart';
import '../widgets/txn_tile.dart';
import 'calendar_view.dart';
import 'manual_entry_page.dart';
import 'search_page.dart';

/// 默认落地页：看每一笔账单。
/// 顶部一行「剩余预算」是第 7 点的只读提示；日历标色是第 5 点的独立系统，
/// 两者在这里只是并列展示，没有任何联动逻辑。
class TransactionsPage extends StatefulWidget {
  const TransactionsPage({super.key});

  @override
  State<TransactionsPage> createState() => _TransactionsPageState();
}

class _TransactionsPageState extends State<TransactionsPage> {
  String? _month;
  bool _calendar = false;
  String? _selectedDay;
  bool _warningDismissed = false;

  /// 列表默认只显示最近 7 天（有账目的「天」），点「查看更早」逐步放开。
  int _visibleDayCount = 7;

  @override
  Widget build(BuildContext context) {
    final c = LedgerScope.of(context);
    final entries = c.entries;
    final month = _month ?? (entries.isEmpty
        ? LedgerEntry.monthKeyOf(DateTime.now())
        : entries.first.monthKey);
    final earliest = LedgerStats.earliestMonth(entries) ?? month;
    final latest = entries.isEmpty ? month : entries.first.monthKey;
    final monthEntries = LedgerStats.inMonth(entries, month).toList();
    final engine = DayThresholdEngine(
      upperCents: c.dayUpperCents,
      lowerCents: c.dayLowerCents,
    );
    final agg = LedgerStats.dailyAgg(entries, engine: engine);
    final spent = LedgerStats.netExpenseCents(monthEntries);
    final budget = MonthBudgetEngine(budgetCents: c.monthlyBudgetCents).view(
      month: month,
      spentCents: spent,
      today: DateTime.now(),
    );
    final redAlerts = _redAlerts(month, agg);

    return Column(
      children: [
        PageHeader(
          '流水',
          // 2026-12-01 口径：左上角不写总笔数 / 各渠道笔数；
          // 日上限 / 下限合成一个可点击按钮，点进去可编辑。
          actions: [
            _ThresholdButton(
              upperCents: c.dayUpperCents,
              lowerCents: c.dayLowerCents,
              onTap: () => _editThresholds(context, c),
            ),
            HeaderIconButton(
              icon: Icons.add_rounded,
              tooltip: '记一笔',
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => const ManualEntryPage()),
              ),
            ),
            HeaderIconButton(
              icon: Icons.search_rounded,
              tooltip: '搜索账目',
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => const SearchPage()),
              ),
            ),
            HeaderIconButton(
              icon: _calendar ? Icons.view_list_rounded : Icons.calendar_month_outlined,
              tooltip: _calendar ? '切到列表' : '切到日历',
              onTap: () => setState(() {
                _calendar = !_calendar;
                _selectedDay = null;
              }),
            ),
          ],
        ),
        if (c.warning != null && !_warningDismissed)
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 10),
            child: _Notice(
              color: AppColors.accentSoft,
              icon: Icons.info_outline_rounded,
              text: c.warning!,
              onClose: () => setState(() => _warningDismissed = true),
            ),
          ),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
            children: [
              _MonthBar(
                month: month,
                canPrev: month.compareTo(earliest) > 0,
                canNext: month.compareTo(latest) < 0,
                onStep: (delta) {
                  final p = month.split('-');
                  final d = DateTime(int.parse(p[0]), int.parse(p[1]) + delta, 1);
                  setState(() {
                    _month = LedgerEntry.monthKeyOf(d);
                    _selectedDay = null;
                  });
                },
              ),
              const SizedBox(height: 10),
              _BudgetStrip(
                view: budget,
                onEdit: () => _editBudget(context, c),
              ),
              const SizedBox(height: 12),
              if (redAlerts.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: _Notice(
                    color: AppColors.markRedSoft,
                    icon: Icons.trending_up_rounded,
                    text: '${friendlyDay(redAlerts.first)}起出现连续 '
                        '${AppDefaults.consecutiveRedDays} 天超过日上限（同一段只提示一次）',
                  ),
                ),
              if (_calendar)
                card(
                  padding: const EdgeInsets.all(16),
                  child: CalendarView(
                    month: month,
                    agg: agg,
                    selectedDay: _selectedDay,
                    onSelectDay: (d) => setState(() => _selectedDay = d),
                  ),
                ),
              const SizedBox(height: 16),
              if (_calendar)
                _calendarDetail(context, c, month, monthEntries, agg)
              else
                _groupedList(context, c, monthEntries, agg),
            ],
          ),
        ),
      ],
    );
  }

  List<String> _redAlerts(String month, Map<String, DayAgg> agg) {
    final p = month.split('-');
    final total = daysInMonth(int.parse(p[0]), int.parse(p[1]));
    return RedAlertPlanner().plan([
      for (var d = 1; d <= total; d++)
        (
          day: '$month-${d.toString().padLeft(2, '0')}',
          mark: agg['$month-${d.toString().padLeft(2, '0')}']?.mark ??
              DayMark.none,
        ),
    ]);
  }

  Widget _groupedList(
    BuildContext context,
    LedgerController c,
    List<LedgerEntry> monthEntries,
    Map<String, DayAgg> agg,
  ) {
    if (monthEntries.isEmpty) return const _Empty('这个月还没有账目');
    final groups = <String, List<LedgerEntry>>{};
    for (final e in monthEntries) {
      groups.putIfAbsent(e.dayKey, () => []).add(e);
    }
    final days = groups.keys.toList()..sort((a, b) => b.compareTo(a));

    // 最近 7 天：按天分页，先显示前 _visibleDayCount 个「天」。
    final shown = days.length <= _visibleDayCount
        ? days
        : days.sublist(0, _visibleDayCount);
    final hasMore = days.length > _visibleDayCount;

    return Column(
      children: [
        for (final day in shown)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: card(
              padding: const EdgeInsets.fromLTRB(14, 12, 14, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _DayHeader(day: day, agg: agg[day]),
                  for (final e in groups[day]!)
                    TxnTile(
                      entry: e,
                      onTap: () => _showDetail(context, c, e),
                      onEdit: () => _editEntry(context, e),
                    ),
                ],
              ),
            ),
          ),
        if (hasMore)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () => setState(() => _visibleDayCount += 7),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.inkSub,
                  side: const BorderSide(color: AppColors.line),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                child: Text('查看更早（还有 ${days.length - shown.length} 天）'),
              ),
            ),
          ),
      ],
    );
  }

  Widget _calendarDetail(
    BuildContext context,
    LedgerController c,
    String month,
    List<LedgerEntry> monthEntries,
    Map<String, DayAgg> agg,
  ) {
    if (_selectedDay != null) {
      final rows =
          monthEntries.where((e) => e.dayKey == _selectedDay).toList();
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text('${friendlyDay(_selectedDay!)} 的明细',
                  style: const TextStyle(
                      color: AppColors.ink,
                      fontSize: 15,
                      fontWeight: FontWeight.w700)),
              const Spacer(),
              TextButton(
                onPressed: () => setState(() => _selectedDay = null),
                child: const Text('看整月'),
              ),
            ],
          ),
          const SizedBox(height: 8),
          if (rows.isEmpty)
            const _Empty('这天没有账目')
          else
            card(
              padding: const EdgeInsets.fromLTRB(14, 8, 14, 8),
              child: Column(
                children: [
                  for (final e in rows)
                    TxnTile(
                      entry: e,
                      onTap: () => _showDetail(context, c, e),
                      onEdit: () => _editEntry(context, e),
                    ),
                ],
              ),
            ),
        ],
      );
    }
    final days = agg.keys.where((k) => k.startsWith(month)).toList()
      ..sort((a, b) => b.compareTo(a));
    if (days.isEmpty) return const _Empty('这个月还没有账目');
    return card(
      padding: const EdgeInsets.fromLTRB(14, 8, 14, 8),
      child: Column(
        children: [
          for (final d in days)
            InkWell(
              onTap: () => setState(() => _selectedDay = d),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
                child: Row(
                  children: [
                    _MarkDot(mark: agg[d]!.mark),
                    const SizedBox(width: 10),
                    Text(friendlyDay(d),
                        style: const TextStyle(
                            color: AppColors.ink, fontSize: 13.5)),
                    const Spacer(),
                    Text('${agg[d]!.count} 笔',
                        style: const TextStyle(
                            color: AppColors.inkFaint, fontSize: 11.5)),
                    const SizedBox(width: 14),
                    AmountText(cents: agg[d]!.netExpenseCents, size: 13.5),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  /// 打开编辑表单：与新增共用同一个页面，传 `editing` 进编辑模式。
  void _editEntry(BuildContext context, LedgerEntry e) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => ManualEntryPage(editing: e)),
    );
  }

  void _showDetail(BuildContext context, LedgerController c, LedgerEntry e) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _TxnDetail(entry: e, controller: c),
    );
  }

  /// 编辑日上限 / 日下限。改完立即落库，日历标色随 engine 重算（build 里
  /// 每次都用 [c.dayUpperCents]/[c.dayLowerCents] 现算 engine，故无需手动刷新）。
  Future<void> _editThresholds(BuildContext context, LedgerController c) async {
    await showDialog<void>(
      context: context,
      builder: (_) => _ThresholdEditor(controller: c),
    );
  }

  Future<void> _editBudget(BuildContext context, LedgerController c) async {
    await showDialog<void>(
      context: context,
      builder: (_) => _BudgetEditor(controller: c),
    );
  }
}

/// 左上角「日上限 / 日下限」合成按钮。点进去编辑两个阈值。
class _ThresholdButton extends StatelessWidget {
  final int upperCents;
  final int? lowerCents;
  final VoidCallback onTap;

  const _ThresholdButton({
    required this.upperCents,
    required this.lowerCents,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final upper = upperCents ~/ 100;
    final lowerLabel = lowerCents == null ? '无' : '${lowerCents! ~/ 100}';
    return Tooltip(
      // 完整语义放 tooltip：标题行横向空间有限，按钮只留「日 55/20」。
      message: lowerCents == null
          ? '日上限 $upper 元 / 日下限未设，点按编辑'
          : '日上限 $upper 元 / 日下限 ${lowerCents! ~/ 100} 元，点按编辑',
      child: Material(
        color: AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimens.radiusSmall),
          side: const BorderSide(color: AppColors.line),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(AppDimens.radiusSmall),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.speed_outlined, size: 15, color: AppColors.inkSub),
                const SizedBox(width: 5),
                Text(
                  '日 $upper/$lowerLabel',
                  style: const TextStyle(
                      color: AppColors.ink, fontSize: 12.5, fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// 日阈值编辑弹窗：上限必填（元），下限可空（空 = 关闭日下限）。
class _ThresholdEditor extends StatefulWidget {
  final LedgerController controller;
  const _ThresholdEditor({required this.controller});

  @override
  State<_ThresholdEditor> createState() => _ThresholdEditorState();
}

class _ThresholdEditorState extends State<_ThresholdEditor> {
  late final TextEditingController _upper;
  late final TextEditingController _lower;
  String? _error;

  @override
  void initState() {
    super.initState();
    _upper = TextEditingController(
        text: (widget.controller.dayUpperCents / 100).toStringAsFixed(0));
    final l = widget.controller.dayLowerCents;
    _lower = TextEditingController(
        text: l == null ? '' : (l / 100).toStringAsFixed(0));
  }

  @override
  void dispose() {
    _upper.dispose();
    _lower.dispose();
    super.dispose();
  }

  void _save() {
    final upperYuan = int.tryParse(_upper.text.trim());
    if (upperYuan == null || upperYuan <= 0) {
      setState(() => _error = '上限需填一个大于 0 的整数（元）');
      return;
    }
    final lowerText = _lower.text.trim();
    int? lowerCents;
    if (lowerText.isNotEmpty) {
      final lowerYuan = int.tryParse(lowerText);
      if (lowerYuan == null || lowerYuan < 0) {
        setState(() => _error = '下限需为大于等于 0 的整数（元），留空表示关闭');
        return;
      }
      lowerCents = lowerYuan * 100;
    }
    widget.controller.setDayThresholds(
      upperCents: upperYuan * 100,
      lowerCents: lowerCents,
    );
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
        title: const Text('日阈值', style: TextStyle(fontWeight: FontWeight.w700)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _Field(
              controller: _upper,
              label: '日上限（元）',
              hint: '超过此金额当天标红',
            ),
            const SizedBox(height: 12),
            _Field(
              controller: _lower,
              label: '日下限（元，可留空）',
              hint: '低于此金额当天标蓝；留空关闭下限',
            ),
            if (_error != null)
              Padding(
                padding: const EdgeInsets.only(top: 10),
                child: Text(_error!,
                    style: const TextStyle(color: AppColors.markRed, fontSize: 12)),
              ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('取消'),
          ),
          FilledButton(
            onPressed: _save,
            style: FilledButton.styleFrom(backgroundColor: AppColors.primary),
            child: const Text('保存'),
          ),
        ],
      );
}

/// 月预算编辑弹窗。
class _BudgetEditor extends StatefulWidget {
  final LedgerController controller;
  const _BudgetEditor({required this.controller});

  @override
  State<_BudgetEditor> createState() => _BudgetEditorState();
}

class _BudgetEditorState extends State<_BudgetEditor> {
  late final TextEditingController _budget;
  String? _error;

  @override
  void initState() {
    super.initState();
    _budget = TextEditingController(
        text: (widget.controller.monthlyBudgetCents / 100).toStringAsFixed(0));
  }

  @override
  void dispose() {
    _budget.dispose();
    super.dispose();
  }

  void _save() {
    final yuan = int.tryParse(_budget.text.trim());
    if (yuan == null || yuan <= 0) {
      setState(() => _error = '预算需填一个大于 0 的整数（元）');
      return;
    }
    widget.controller.setMonthlyBudget(yuan * 100);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
        title: const Text('月预算', style: TextStyle(fontWeight: FontWeight.w700)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _Field(
              controller: _budget,
              label: '本月预算（元）',
              hint: '决定「这个月还有多少钱」',
            ),
            if (_error != null)
              Padding(
                padding: const EdgeInsets.only(top: 10),
                child: Text(_error!,
                    style: const TextStyle(color: AppColors.markRed, fontSize: 12)),
              ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('取消'),
          ),
          FilledButton(
            onPressed: _save,
            style: FilledButton.styleFrom(backgroundColor: AppColors.primary),
            child: const Text('保存'),
          ),
        ],
      );
}

class _Field extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final String hint;

  const _Field({
    required this.controller,
    required this.label,
    required this.hint,
  });

  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style: const TextStyle(
                  color: AppColors.inkSub, fontSize: 12, fontWeight: FontWeight.w600)),
          const SizedBox(height: 6),
          TextField(
            controller: controller,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: const TextStyle(color: AppColors.inkFaint, fontSize: 13),
              isDense: true,
              filled: true,
              fillColor: AppColors.surfaceAlt,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppDimens.radiusSmall),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ],
      );
}

class _MonthBar extends StatelessWidget {
  final String month;
  final bool canPrev;
  final bool canNext;
  final ValueChanged<int> onStep;

  const _MonthBar({
    required this.month,
    required this.canPrev,
    required this.canNext,
    required this.onStep,
  });

  @override
  Widget build(BuildContext context) {
    final p = month.split('-');
    return Row(
      children: [
        Text('${p[0]} 年 ${int.parse(p[1])} 月',
            style: const TextStyle(
                color: AppColors.ink,
                fontSize: 17,
                fontWeight: FontWeight.w700)),
        const Spacer(),
        IconButton(
          onPressed: canPrev ? () => onStep(-1) : null,
          icon: const Icon(Icons.chevron_left_rounded),
          color: AppColors.ink,
          visualDensity: VisualDensity.compact,
        ),
        IconButton(
          onPressed: canNext ? () => onStep(1) : null,
          icon: const Icon(Icons.chevron_right_rounded),
          color: AppColors.ink,
          visualDensity: VisualDensity.compact,
        ),
      ],
    );
  }
}

class _BudgetStrip extends StatelessWidget {
  final MonthBudgetView view;
  final VoidCallback onEdit;
  const _BudgetStrip({required this.view, required this.onEdit});

  @override
  Widget build(BuildContext context) => card(
        padding: const EdgeInsets.all(16),
        color: AppColors.primarySoft,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Text('这个月还有多少钱',
                    style: TextStyle(color: AppColors.inkSub, fontSize: 12)),
                const Spacer(),
                InkWell(
                  borderRadius: BorderRadius.circular(8),
                  onTap: onEdit,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8, vertical: 4),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text('预算 ${yuanText(view.budgetCents)}',
                            style: const TextStyle(
                                color: AppColors.inkSub, fontSize: 11.5)),
                        const SizedBox(width: 2),
                        const Icon(Icons.edit_outlined,
                            size: 13, color: AppColors.inkSub),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              '${view.remainingCents < 0 ? '−' : ''}'
              '${yuanText(view.remainingCents.abs())}',
              style: TextStyle(
                color: view.remainingCents < 0
                    ? AppColors.markRed
                    : AppColors.ink,
                fontSize: 27,
                fontWeight: FontWeight.w800,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
            const SizedBox(height: 10),
            ThinProgress(
              ratio: view.usedRatio,
              // 卡底是浅navy，轨道再用表面灰会糊掉，改用主色 12% 透明。
              background: const Color(0x1F12304A),
            ),
            const SizedBox(height: 8),
            Text(
              '已花 ${yuanText(view.spentCents)} · 日均可用 '
              '${yuanText(view.dailyAvailableCents)} · 剩 ${view.daysLeft} 天',
              style: const TextStyle(color: AppColors.inkSub, fontSize: 11.5),
            ),
          ],
        ),
      );
}

class _DayHeader extends StatelessWidget {
  final String day;
  final DayAgg? agg;
  const _DayHeader({required this.day, required this.agg});

  @override
  Widget build(BuildContext context) {
    final d = dateFromKey(day);
    return Padding(
      padding: const EdgeInsets.only(bottom: 2),
      child: Row(
        children: [
          _MarkDot(mark: agg?.mark ?? DayMark.none),
          const SizedBox(width: 8),
          Text(friendlyDay(day),
              style: const TextStyle(
                  color: AppColors.ink, fontSize: 13, fontWeight: FontWeight.w700)),
          const SizedBox(width: 6),
          Text('周${const ['一', '二', '三', '四', '五', '六', '日'][d.weekday - 1]}',
              style: const TextStyle(color: AppColors.inkFaint, fontSize: 11)),
          const Spacer(),
          if ((agg?.netExpenseCents ?? 0) != 0)
            Text(yuanText(agg!.netExpenseCents),
                style: const TextStyle(
                    color: AppColors.inkSub, fontSize: 12)),
        ],
      ),
    );
  }
}

class _MarkDot extends StatelessWidget {
  final DayMark mark;
  const _MarkDot({required this.mark});

  @override
  Widget build(BuildContext context) {
    final color = switch (mark) {
      DayMark.red => AppColors.markRed,
      DayMark.blue => AppColors.markBlue,
      DayMark.none => AppColors.line,
    };
    return Container(
      width: 7,
      height: 7,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}

class _Notice extends StatelessWidget {
  final Color color;
  final IconData icon;
  final String text;
  final VoidCallback? onClose;

  const _Notice({
    required this.color,
    required this.icon,
    required this.text,
    this.onClose,
  });

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(AppDimens.radiusSmall),
        ),
        child: Row(
          children: [
            Icon(icon, size: 17, color: AppColors.inkSub),
            const SizedBox(width: 8),
            Expanded(
              child: Text(text,
                  style: const TextStyle(
                      color: AppColors.ink, fontSize: 11.5, height: 1.4)),
            ),
            if (onClose != null)
              GestureDetector(
                onTap: onClose,
                child: const Icon(Icons.close_rounded,
                    size: 16, color: AppColors.inkSub),
              ),
          ],
        ),
      );
}

class _Empty extends StatelessWidget {
  final String text;
  const _Empty(this.text);

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 40),
        child: Center(
          child: Text(text,
              style: const TextStyle(color: AppColors.inkFaint, fontSize: 13)),
        ),
      );
}

class _TxnDetail extends StatelessWidget {
  final LedgerEntry entry;
  final LedgerController controller;
  const _TxnDetail({required this.entry, required this.controller});

  @override
  Widget build(BuildContext context) {
    final catalog = LedgerScope.of(context).catalog;
    final main = catalog.byId(entry.mainCategoryId);
    final sub = catalog.byId(entry.subCategoryId);
    final method = catalog.byId(entry.methodId);
    final event = (entry.purpose ?? '').trim();
    final note = (entry.note ?? '').trim();
    final cp = (entry.counterparty ?? '').trim();
    final isIncome = entry.direction == Direction.income;
    // 与流水行同一套标题口径：事件 → 主类别名 → 商户名。
    final title = event.isNotEmpty ? event : (main?.name ?? entry.merchant);
    return Container(
        decoration: const BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
        ),
        padding: const EdgeInsets.fromLTRB(22, 20, 22, 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 36,
                height: 4,
                decoration: BoxDecoration(
                    color: AppColors.line,
                    borderRadius: BorderRadius.circular(99)),
              ),
            ),
            const SizedBox(height: 18),
            Text(title,
                style: const TextStyle(
                    color: AppColors.ink,
                    fontSize: 19,
                    fontWeight: FontWeight.w700)),
            const SizedBox(height: 6),
            AmountText(
              cents: entry.amountCents,
              isIncome: entry.direction == Direction.income,
              isNeutral: entry.isNeutral,
              size: 26,
            ),
            const SizedBox(height: 16),
            _row('时间', '${entry.dayKey} ${hhmm(entry.occurredAt)}'),
            _row('方向', isIncome ? '收入' : '支出'),
            _row('主类别', main?.name ?? '无'),
            _row('副类别', sub?.name ?? '无'),
            _row(isIncome ? '收入来源' : '支付方式',
                method?.name ?? entry.paymentMethod ?? '无'),
            _row('事件', event.isEmpty ? '无' : event),
            _row('备注', note.isEmpty ? '无' : note),
            _row(isIncome ? '转账人' : '付款对象', cp.isEmpty ? '无' : cp),
            if (entry.productDesc.isNotEmpty) _row('商品说明', entry.productDesc),
            if (entry.sourceTxnId.isNotEmpty) _row('交易单号', entry.sourceTxnId),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () {
                  // 先关弹窗再推编辑页：用同一个 NavigatorState 才不会丢层级。
                  final nav = Navigator.of(context);
                  nav.pop();
                  nav.push(MaterialPageRoute<void>(
                      builder: (_) => ManualEntryPage(editing: entry)));
                },
                icon: const Icon(Icons.edit_outlined, size: 17),
                label: const Text('编辑这笔记录'),
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () {
                  controller.toggleExcluded(entry);
                  Navigator.of(context).pop();
                },
                icon: Icon(
                  entry.excludedFromBaseline
                      ? Icons.undo_rounded
                      : Icons.visibility_off_outlined,
                  size: 17,
                ),
                label: Text(entry.excludedFromBaseline
                    ? '恢复计入统计'
                    : '标为异常（账本保留，仅从统计剔除）'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.ink,
                  side: const BorderSide(color: AppColors.line),
                  padding: const EdgeInsets.symmetric(vertical: 13),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: TextButton.icon(
                onPressed: () => _confirmDelete(context),
                icon: const Icon(Icons.delete_outline_rounded, size: 17),
                label: const Text('删除这笔记录'),
                style: TextButton.styleFrom(
                  foregroundColor: AppColors.markRed,
                  padding: const EdgeInsets.symmetric(vertical: 13),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ),
          ],
        ),
      );
  }

  /// 删除前二次确认：删掉后这笔账不再进流水、不再参与任何统计。
  Future<void> _confirmDelete(BuildContext context) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('删除这笔记录？',
            style: TextStyle(fontWeight: FontWeight.w700)),
        content: Text(
          '「${entry.merchant}」${yuanText(entry.amountCents)} 将被永久删除，'
          '不再计入流水与统计。',
          style: const TextStyle(fontSize: 13.5, height: 1.5),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('取消'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: FilledButton.styleFrom(backgroundColor: AppColors.markRed),
            child: const Text('删除'),
          ),
        ],
      ),
    );
    if (ok != true) return;
    controller.deleteEntry(entry);
    if (context.mounted) Navigator.of(context).pop();
  }

  Widget _row(String k, String v) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 5),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 72,
              child: Text(k,
                  style: const TextStyle(
                      color: AppColors.inkFaint, fontSize: 12)),
            ),
            Expanded(
              child: Text(v,
                  style: const TextStyle(
                      color: AppColors.ink, fontSize: 12.5, height: 1.4)),
            ),
          ],
        ),
      );
}
