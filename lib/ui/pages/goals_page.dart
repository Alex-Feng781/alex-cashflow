import 'package:flutter/material.dart';

import '../../core/money.dart';
import '../../domain/saving_goal.dart';
import '../state.dart';
import '../theme.dart';
import '../widgets/amount.dart';
import '../widgets/page_header.dart';

/// 一级入口「目标」：攒钱目标列表（P6，可增删改）。
/// 参考支付宝小荷包：名称 + 已攒金额（大字）+ 可选进度 + 可选倒计时。
/// 目标金额、截止日都可空（互不影响）：
/// 金额空 → 不显示进度条/百分比；日期空 → 不显示倒计时/月均；
/// 两者都空 → 退化成纯存钱罐，只累计已攒金额。
class GoalsPage extends StatefulWidget {
  const GoalsPage({super.key});

  @override
  State<GoalsPage> createState() => _GoalsPageState();
}

class _GoalsPageState extends State<GoalsPage> {
  @override
  Widget build(BuildContext context) {
    final c = LedgerScope.of(context);
    final goals = c.goals;
    return Column(
      children: [
        PageHeader(
          '目标',
          subtitle: '慢慢攒，一点点靠近',
          actions: [
            HeaderIconButton(
              icon: Icons.add_rounded,
              tooltip: '添加目标',
              onTap: () => _editGoal(context, c),
            ),
          ],
        ),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
            children: [
              const SectionTitle('攒钱目标', hint: '目标金额和截止日都可以不设'),
              if (goals.isEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 48),
                  child: Center(
                    child: Text('还没有攒钱目标，点右上角 + 添加一个',
                        style: TextStyle(
                            color: AppColors.inkFaint, fontSize: 13)),
                  ),
                )
              else
                for (final g in goals)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: _GoalCard(
                      goal: g,
                      onEdit: () => _editGoal(context, c, existing: g),
                      onUpdateSaved: () => _editSaved(context, c, g),
                      onDelete: () => _confirmDelete(context, c, g),
                    ),
                  ),
            ],
          ),
        ),
      ],
    );
  }

  /// 新增 / 编辑目标：名称必填，目标金额与截止日都可空。
  Future<void> _editGoal(
    BuildContext context,
    LedgerController c, {
    SavingGoal? existing,
  }) async {
    final nameCtrl = TextEditingController(text: existing?.name ?? '');
    final amountCtrl = TextEditingController(
        text: existing?.targetCents == null
            ? ''
            : Money.formatYuan(existing!.targetCents!));
    DateTime? deadline = existing?.deadline;

    final result = await showDialog<Map<String, Object?>>(
      context: context,
      builder: (_) => _GoalFormDialog(
        title: existing == null ? '添加目标' : '编辑目标',
        nameCtrl: nameCtrl,
        amountCtrl: amountCtrl,
        deadline: deadline,
      ),
    );
    if (result == null) return;

    final name = (result['name'] as String).trim();
    if (name.isEmpty) return;

    final amountRaw = (result['amount'] as String).trim();
    int? targetCents;
    if (amountRaw.isNotEmpty) {
      try {
        final v = Money.yuanToCents(amountRaw);
        targetCents = v <= 0 ? null : v;
      } on Object {
        targetCents = null;
      }
    }
    final deadlineResult = result['deadline'] as DateTime?;

    if (existing == null) {
      await c.addGoal(
          name: name, targetCents: targetCents, deadline: deadlineResult);
    } else {
      await c.updateGoal(existing.id,
          name: name, targetCents: targetCents, deadline: deadlineResult);
    }
  }

  /// 更新已攒金额（一次写值，与记账分开）。
  Future<void> _editSaved(
      BuildContext context, LedgerController c, SavingGoal g) async {
    final textCtrl = TextEditingController(text: Money.formatYuan(g.savedCents));
    textCtrl.selection =
        TextSelection(baseOffset: 0, extentOffset: textCtrl.text.length);
    final result = await showDialog<String>(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: Text('更新「${g.name}」已攒',
            style: const TextStyle(
                color: AppColors.ink,
                fontSize: 16,
                fontWeight: FontWeight.w700)),
        content: TextField(
          controller: textCtrl,
          keyboardType:
              const TextInputType.numberWithOptions(decimal: true),
          autofocus: true,
          decoration: const InputDecoration(
            labelText: '已攒金额（元）',
            prefixText: '¥ ',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('取消'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white),
            onPressed: () => Navigator.of(context).pop(textCtrl.text),
            child: const Text('保存'),
          ),
        ],
      ),
    );
    if (result == null) return;
    try {
      final cents = Money.yuanToCents(result);
      await c.setGoalSaved(g.id, cents < 0 ? 0 : cents);
    } on Object {
      // 非法金额静默忽略。
    }
  }

  Future<void> _confirmDelete(
      BuildContext context, LedgerController c, SavingGoal g) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: const Text('删除目标',
            style: TextStyle(
                color: AppColors.ink,
                fontSize: 16,
                fontWeight: FontWeight.w700)),
        content: Text('确定删除「${g.name}」吗？已攒金额会一并移除。',
            style: const TextStyle(color: AppColors.inkSub, fontSize: 13)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('取消'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
                backgroundColor: AppColors.markRed,
                foregroundColor: Colors.white),
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('删除'),
          ),
        ],
      ),
    );
    if (ok == true) await c.deleteGoal(g.id);
  }
}

/// 目标新增/编辑弹窗。名称必填；目标金额、截止日都可留空。
class _GoalFormDialog extends StatefulWidget {
  final String title;
  final TextEditingController nameCtrl;
  final TextEditingController amountCtrl;
  final DateTime? deadline;

  const _GoalFormDialog({
    required this.title,
    required this.nameCtrl,
    required this.amountCtrl,
    required this.deadline,
  });

  @override
  State<_GoalFormDialog> createState() => _GoalFormDialogState();
}

class _GoalFormDialogState extends State<_GoalFormDialog> {
  DateTime? _deadline;

  @override
  void initState() {
    super.initState();
    _deadline = widget.deadline;
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: AppColors.surface,
      title: Text(widget.title,
          style: const TextStyle(
              color: AppColors.ink,
              fontSize: 16,
              fontWeight: FontWeight.w700)),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: widget.nameCtrl,
              autofocus: true,
              decoration: const InputDecoration(
                labelText: '名称',
                hintText: '例如：去看演唱会',
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: widget.amountCtrl,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: '目标金额（元，可留空）',
                prefixText: '¥ ',
                hintText: '留空 = 不设金额，纯存钱罐',
              ),
            ),
            const SizedBox(height: 16),
            // 截止日：可设置 / 清除 / 留空。
            Row(
              children: [
                Expanded(
                  child: Text(
                    _deadline == null
                        ? '截止日（可留空）'
                        : '截止 ${_deadline!.year}-${_deadline!.month.toString().padLeft(2, '0')}-${_deadline!.day.toString().padLeft(2, '0')}',
                    style: TextStyle(
                        color: _deadline == null
                            ? AppColors.inkSub
                            : AppColors.ink,
                        fontSize: 13.5),
                  ),
                ),
                TextButton(
                  onPressed: () => _pickDeadline(),
                  child: Text(_deadline == null ? '设置' : '修改'),
                ),
                if (_deadline != null)
                  TextButton(
                    onPressed: () => setState(() => _deadline = null),
                    child: const Text('清除'),
                  ),
              ],
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('取消'),
        ),
        FilledButton(
          style: FilledButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white),
          onPressed: () => Navigator.of(context).pop({
            'name': widget.nameCtrl.text,
            'amount': widget.amountCtrl.text,
            'deadline': _deadline,
          }),
          child: const Text('保存'),
        ),
      ],
    );
  }

  Future<void> _pickDeadline() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _deadline ?? DateTime.now().add(const Duration(days: 365)),
      firstDate: DateTime(2026, 12, 1),
      lastDate: DateTime(2035, 12, 31),
    );
    if (picked != null) setState(() => _deadline = picked);
  }
}

class _GoalCard extends StatelessWidget {
  final SavingGoal goal;
  final VoidCallback onEdit;
  final VoidCallback onUpdateSaved;
  final VoidCallback onDelete;

  const _GoalCard({
    required this.goal,
    required this.onEdit,
    required this.onUpdateSaved,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final hasTarget = goal.hasTarget;
    final hasDeadline = goal.hasDeadline;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppDimens.radius),
        boxShadow: AppShadows.card,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: AppColors.accentSoft,
                  borderRadius: BorderRadius.circular(11),
                ),
                child: const Icon(Icons.flag_rounded,
                    size: 17, color: AppColors.accent),
              ),
              const SizedBox(width: 11),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(goal.name,
                        style: const TextStyle(
                            color: AppColors.ink,
                            fontSize: 15,
                            fontWeight: FontWeight.w700)),
                    if (hasTarget || hasDeadline)
                      Text(
                        [
                          if (hasTarget) '目标 ${yuanText(goal.targetCents!)}',
                          if (hasDeadline) '${goal.deadlineLabel} 前',
                        ].join(' · '),
                        style: const TextStyle(
                            color: AppColors.inkSub, fontSize: 11),
                      ),
                  ],
                ),
              ),
              // 编辑 / 删除入口。
              IconButton(
                onPressed: onEdit,
                icon: const Icon(Icons.edit_rounded, size: 18),
                color: AppColors.inkSub,
                visualDensity: VisualDensity.compact,
                tooltip: '编辑',
              ),
              IconButton(
                onPressed: onDelete,
                icon: const Icon(Icons.delete_outline_rounded, size: 18),
                color: AppColors.inkSub,
                visualDensity: VisualDensity.compact,
                tooltip: '删除',
              ),
            ],
          ),
          const SizedBox(height: 14),
          // 已攒金额（大字）。
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              AmountText(cents: goal.savedCents, isIncome: true, size: 26),
              const SizedBox(width: 8),
              if (hasTarget)
                Text(
                  '已攒 / ${yuanText(goal.targetCents!)}',
                  style: const TextStyle(
                      color: AppColors.inkFaint, fontSize: 11.5),
                )
              else
                const Text('已攒',
                    style: TextStyle(
                        color: AppColors.inkFaint, fontSize: 11.5)),
            ],
          ),
          // 进度条（目标金额非空才显示）。
          if (hasTarget) ...[
            const SizedBox(height: 12),
            ThinProgress(ratio: goal.progressRatio),
            const SizedBox(height: 8),
            Text(
              goal.reached
                  ? '已完成'
                  : '${(goal.progressRatio * 100).toStringAsFixed(0)}%',
              style: const TextStyle(color: AppColors.inkSub, fontSize: 11),
            ),
          ],
          // 倒计时 / 月均（截止日非空才显示）。
          if (hasDeadline) ...[
            const SizedBox(height: 10),
            Text(
              _deadlineHint(goal),
              style: const TextStyle(color: AppColors.inkSub, fontSize: 11.5),
            ),
          ],
          const SizedBox(height: 10),
          Row(
            children: [
              const Spacer(),
              TextButton(
                onPressed: onUpdateSaved,
                style: TextButton.styleFrom(
                  foregroundColor: AppColors.primary,
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  minimumSize: const Size(0, 32),
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: const Text('更新进度',
                    style: TextStyle(
                        fontSize: 12, fontWeight: FontWeight.w600)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _deadlineHint(SavingGoal g) {
    final left = g.daysLeft!;
    if (left <= 0) return '已到截止日';
    final mn = g.monthlyNeeded;
    if (mn == null) return '还有 $left 天';
    return '还有 $left 天 · 月均需攒 ${yuanText(mn)}';
  }
}
