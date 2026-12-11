import 'package:flutter/material.dart';

import '../../core/money.dart';
import '../theme.dart';

String yuanText(int cents) => '¥${Money.formatYuan(cents)}';

/// 金额展示。方向用颜色与符号表达，不改变底层 int 分的存储语义。
class AmountText extends StatelessWidget {
  final int cents;
  final bool isIncome;
  final bool isNeutral;
  final double size;
  final FontWeight weight;

  const AmountText({
    super.key,
    required this.cents,
    this.isIncome = false,
    this.isNeutral = false,
    this.size = 16,
    this.weight = FontWeight.w700,
  });

  @override
  Widget build(BuildContext context) {
    final color = isNeutral
        ? AppColors.inkFaint
        : (isIncome ? AppColors.income : AppColors.expense);
    // cents 可能为负（例如剩余预算超支）；格式化统一用绝对值，
    // 避免 formatYuan 自带的 '-' 与方向符号叠成双重负号。
    final sign = isNeutral ? '' : (isIncome ? '+' : '−');
    return Text(
      '$sign${yuanText(cents.abs())}',
      style: TextStyle(
        color: color,
        fontSize: size,
        fontWeight: weight,
        fontFeatures: const [FontFeature.tabularFigures()],
      ),
    );
  }
}

class SectionTitle extends StatelessWidget {
  final String title;
  final String? hint;
  final Widget? trailing;

  const SectionTitle(this.title, {super.key, this.hint, this.trailing});

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: AppDimens.gap),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: const TextStyle(
                          color: AppColors.ink,
                          fontSize: 16,
                          fontWeight: FontWeight.w700)),
                  if (hint != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 3),
                      child: Text(hint!,
                          style: const TextStyle(
                              color: AppColors.inkSub, fontSize: 11.5)),
                    ),
                ],
              ),
            ),
            if (trailing != null) trailing!,
          ],
        ),
      );
}

/// 细进度条。比例用 double 只影响宽度，绝不参与金额计算。
class ThinProgress extends StatelessWidget {
  final double ratio;
  final Color color;
  final Color background;

  const ThinProgress({
    super.key,
    required this.ratio,
    this.color = AppColors.primary,
    this.background = AppColors.line,
  });

  @override
  Widget build(BuildContext context) => ClipRRect(
        borderRadius: BorderRadius.circular(99),
        // 轨道底色必须自己画：之前只用 [background] 当参数却没铺上去，
        // 比例很小的时候整条只剩下一小截深色胶囊，看起来像个圆点。
        child: Container(
          height: 8,
          color: background,
          child: LayoutBuilder(
            builder: (context, box) => Align(
              alignment: Alignment.centerLeft,
              child: Container(
                width: box.maxWidth * ratio.clamp(0.0, 1.0),
                decoration: BoxDecoration(
                    color: color, borderRadius: BorderRadius.circular(99)),
              ),
            ),
          ),
        ),
      );
}
