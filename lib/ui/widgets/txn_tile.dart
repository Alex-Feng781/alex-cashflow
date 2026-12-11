import 'package:flutter/material.dart';

import '../../data/models/models.dart';
import '../../domain/category_rules.dart';
import '../../domain/ledger_entry.dart';
import '../state.dart';
import '../theme.dart';
import 'amount.dart';
import 'category_icon.dart';

String hhmm(DateTime d) =>
    '${d.hour.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')}';

String friendlyDay(String dayKey) {
  final p = dayKey.split('-');
  return '${int.parse(p[1])}月${int.parse(p[2])}日';
}

class TxnTile extends StatelessWidget {
  final LedgerEntry entry;
  final VoidCallback? onTap;

  /// 行末编辑按钮；为 null 时不显示（只读降级时用）。
  final VoidCallback? onEdit;

  const TxnTile({super.key, required this.entry, this.onTap, this.onEdit});

  @override
  Widget build(BuildContext context) {
    // 三层分类优先：手工记账/新账用主类别名 + 主类别图标；
    // 旧账（三层分类为 NULL）回退到旧的钱包派生名 + 钱包色。
    final catalog = LedgerScope.of(context).catalog;
    final mainItem = catalog.byId(entry.mainCategoryId);
    final displayCategory = mainItem?.name ?? entry.categoryName;
    final colorValue = mainItem?.colorValue ??
        CategoryRules.info(entry.walletId).colorValue;
    final glyph = glyphOf(mainItem?.id ?? entry.categoryName);
    final neutral = entry.isNeutral;

    // 标题取「事件」；事件为空回退主类别名（用户 2026-12-02 确认的口径），
    // 主类别也没有才用商户名兜底，避免出现空白行。
    final event = (entry.purpose ?? '').trim();
    final title = event.isNotEmpty
        ? event
        : (displayCategory.isNotEmpty ? displayCategory : entry.merchant);

    final meta = [
      hhmm(entry.occurredAt),
      // 标题已经是分类名时不要重复一遍。
      if (event.isNotEmpty && displayCategory.isNotEmpty) displayCategory,
      if (entry.excludedFromBaseline) '已剔除统计',
    ].join(' · ');

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppDimens.radiusSmall),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 11),
        child: Row(
          children: [
            CategoryIcon(glyph: glyph, color: Color(colorValue), size: 36),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: entry.excludedFromBaseline
                          ? AppColors.inkFaint
                          : AppColors.ink,
                      fontSize: 14.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    meta,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                        color: AppColors.inkSub, fontSize: 11.5),
                  ),
                  const SizedBox(height: 2),
                  // 渠道独立一行：与「时间·分类」挤在一起时真机上会被截成
                  // 「支付宝·银…」，正是这次要消除的误读来源。
                  Text(
                    entry.channelLabel,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                        color: AppColors.inkFaint, fontSize: 10.5),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                AmountText(
                  cents: entry.amountCents,
                  isIncome: entry.direction == Direction.income,
                  isNeutral: neutral,
                  size: 15,
                ),
                if (neutral)
                  const Text('不计收支',
                      style: TextStyle(color: AppColors.inkFaint, fontSize: 10)),
              ],
            ),
            if (onEdit != null) ...[
              const SizedBox(width: 8),
              _EditDot(onTap: onEdit!),
            ],
          ],
        ),
      ),
    );
  }
}

/// 行末编辑按钮：28×28 中性小方块，不占整行、不抢金额。
class _EditDot extends StatelessWidget {
  final VoidCallback onTap;
  const _EditDot({required this.onTap});

  @override
  Widget build(BuildContext context) => InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(9),
        child: Container(
          width: 28,
          height: 28,
          decoration: BoxDecoration(
            color: AppColors.surfaceAlt,
            borderRadius: BorderRadius.circular(9),
          ),
          child: const Icon(Icons.edit_outlined,
              size: 14, color: AppColors.inkSub),
        ),
      );
}
