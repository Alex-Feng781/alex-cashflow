import 'package:flutter/material.dart';

import '../../domain/category_dimension.dart';
import '../../domain/category_palette.dart';
import '../state.dart';
import '../theme.dart';
import '../widgets/category_icon.dart';

/// 分类管理页（2026-12-02）。
///
/// 补的是「有能力、没入口」：数据层的增删改色排序早在 P4 就做完了，
/// 但整个 App 里没有一处调它，用户自然找不到怎么加主类别 / 副类别 / 支付方式。
///
/// 三组各成一张卡，顶部「支出 / 收入」切换；主类别行首用专属图标，
/// 副类别与支付方式没有图标，仍用色点。
class CategoryManagePage extends StatefulWidget {
  const CategoryManagePage({super.key});

  @override
  State<CategoryManagePage> createState() => _CategoryManagePageState();
}

class _CategoryManagePageState extends State<CategoryManagePage> {
  /// true = 支出，false = 收入。支付方式层两向共用，不受此开关影响。
  bool _expense = true;

  CategoryDirection get _dir =>
      _expense ? CategoryDirection.expense : CategoryDirection.income;

  @override
  Widget build(BuildContext context) {
    final c = LedgerScope.of(context);
    final catalog = c.catalog;

    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        backgroundColor: AppColors.bg,
        foregroundColor: AppColors.ink,
        elevation: 0,
        title: const Text('分类管理',
            style: TextStyle(
                color: AppColors.ink,
                fontSize: 20,
                fontWeight: FontWeight.w700)),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 28),
          children: [
            _Switch(
              expense: _expense,
              onChanged: (v) => setState(() => _expense = v),
            ),
            const SizedBox(height: 14),
            _GroupCard(
              title: '主类别',
              layer: CategoryLayer.main,
              items: catalog.forDirection(CategoryLayer.main, _dir),
              controller: c,
              direction: _dir,
            ),
            const SizedBox(height: 12),
            _GroupCard(
              title: '副类别',
              layer: CategoryLayer.sub,
              items: catalog.forDirection(CategoryLayer.sub, _dir),
              controller: c,
              direction: _dir,
            ),
            const SizedBox(height: 12),
            _GroupCard(
              title: '支付方式',
              layer: CategoryLayer.method,
              // 支付方式对收支通用（both），方向过滤后仍是同一批。
              items: catalog.forDirection(CategoryLayer.method, _dir),
              controller: c,
              direction: CategoryDirection.both,
              hint: '支出与收入共用同一组',
            ),
          ],
        ),
      ),
    );
  }
}

class _Switch extends StatelessWidget {
  final bool expense;
  final ValueChanged<bool> onChanged;
  const _Switch({required this.expense, required this.onChanged});

  @override
  Widget build(BuildContext context) => Row(
        children: [
          _pill('支出', expense, () => onChanged(true)),
          const SizedBox(width: 8),
          _pill('收入', !expense, () => onChanged(false)),
        ],
      );

  Widget _pill(String text, bool on, VoidCallback onTap) => Material(
        color: on ? AppColors.primary : AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(99),
          side: BorderSide(color: on ? AppColors.primary : AppColors.line),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(99),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 9),
            child: Text(
              text,
              style: TextStyle(
                color: on ? Colors.white : AppColors.inkSub,
                fontSize: 13.5,
                fontWeight: on ? FontWeight.w700 : FontWeight.w500,
              ),
            ),
          ),
        ),
      );
}

class _GroupCard extends StatelessWidget {
  final String title;
  final CategoryLayer layer;
  final List<CategoryItem> items;
  final LedgerController controller;
  final CategoryDirection direction;
  final String? hint;

  const _GroupCard({
    required this.title,
    required this.layer,
    required this.items,
    required this.controller,
    required this.direction,
    this.hint,
  });

  @override
  Widget build(BuildContext context) => Container(
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppDimens.radius),
          boxShadow: AppShadows.card,
        ),
        padding: const EdgeInsets.fromLTRB(14, 12, 14, 6),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(title,
                    style: const TextStyle(
                        color: AppColors.ink,
                        fontSize: 13,
                        fontWeight: FontWeight.w700)),
                const SizedBox(width: 8),
                if (hint != null)
                  Expanded(
                    child: Text(hint!,
                        style: const TextStyle(
                            color: AppColors.inkFaint, fontSize: 10.5)),
                  )
                else
                  const Spacer(),
                TextButton.icon(
                  onPressed: () => _create(context),
                  icon: const Icon(Icons.add_rounded, size: 15),
                  label: const Text('新建'),
                  style: TextButton.styleFrom(
                    foregroundColor: AppColors.primary,
                    padding: const EdgeInsets.symmetric(horizontal: 6),
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    textStyle: const TextStyle(
                        fontSize: 12.5, fontWeight: FontWeight.w700),
                  ),
                ),
              ],
            ),
            if (items.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 14),
                child: Text('这一层还没有分类',
                    style: TextStyle(color: AppColors.inkFaint, fontSize: 12.5)),
              )
            else
              for (final item in items) _row(context, item),
          ],
        ),
      );

  Widget _row(BuildContext context, CategoryItem item) => Container(
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: AppColors.line)),
        ),
        padding: const EdgeInsets.symmetric(vertical: 9),
        child: Row(
          children: [
            // 主类别用专属图标，其余两层用色点（它们没有图标语义）。
            if (layer == CategoryLayer.main)
              CategoryIcon(
                glyph: glyphOf(item.id),
                color: Color(item.colorValue),
                size: 28,
                glyphRatio: 0.54,
              )
            else
              Container(
                width: 12,
                height: 12,
                margin: const EdgeInsets.symmetric(horizontal: 8),
                decoration: BoxDecoration(
                  color: Color(item.colorValue),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(item.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                      color: AppColors.ink,
                      fontSize: 14.5,
                      fontWeight: FontWeight.w500)),
            ),
            if (item.isBuiltin)
              Container(
                margin: const EdgeInsets.only(right: 4),
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: AppColors.surfaceAlt,
                  borderRadius: BorderRadius.circular(5),
                ),
                child: const Text('内置',
                    style:
                        TextStyle(color: AppColors.inkFaint, fontSize: 9.5)),
              ),
            TextButton(
              onPressed: () => _edit(context, item),
              style: TextButton.styleFrom(
                foregroundColor: AppColors.primary,
                padding: const EdgeInsets.symmetric(horizontal: 8),
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                textStyle:
                    const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700),
              ),
              child: const Text('改'),
            ),
            IconButton(
              onPressed: () => _delete(context, item),
              icon: const Icon(Icons.delete_outline_rounded, size: 17),
              color: AppColors.inkFaint,
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(minWidth: 28, minHeight: 28),
              tooltip: '删除',
            ),
          ],
        ),
      );

  Future<void> _create(BuildContext context) async {
    final draft = await showDialog<_Draft>(
      context: context,
      builder: (_) => _EditDialog(
        title: '新建$title',
        initialName: '',
        initialColor: _palette.first,
      ),
    );
    if (draft == null) return;
    await controller.addCategory(
      layer: layer,
      direction: direction,
      name: draft.name,
      colorValue: draft.color,
    );
  }

  Future<void> _edit(BuildContext context, CategoryItem item) async {
    final draft = await showDialog<_Draft>(
      context: context,
      builder: (_) => _EditDialog(
        title: '编辑「${item.name}」',
        initialName: item.name,
        initialColor: item.colorValue,
      ),
    );
    if (draft == null) return;
    if (draft.name != item.name) {
      await controller.renameCategory(item.id, draft.name);
    }
    if (draft.color != item.colorValue) {
      await controller.recolorCategory(item.id, draft.color);
    }
  }

  Future<void> _delete(BuildContext context, CategoryItem item) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('删除「${item.name}」？',
            style: const TextStyle(fontWeight: FontWeight.w700)),
        content: const Text(
          '删除后它不再出现在选择列表里。已经用过这个类别的账目不会丢，'
          '但会显示成「无」。',
          style: TextStyle(fontSize: 13.5, height: 1.55),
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
    await controller.deleteCategory(item.id);
  }
}

/// 新建 / 改色可选色板，与主类别图标描色同一套。
///
/// 顺序按「互相之间色相差最大」排：相邻两个永远不像，用户随手点一个也不会撞色。
const List<int> _palette = [
  CategoryPalette.lodging, // 紫灰
  CategoryPalette.shopping, // 雾蓝
  CategoryPalette.food, // 暖橙棕
  CategoryPalette.transport, // 墨绿灰
  CategoryPalette.research, // 莓紫
  CategoryPalette.scholarship, // 金铜
  CategoryPalette.allowance, // 收入绿
  CategoryPalette.other, // 中性灰
];

class _Draft {
  final String name;
  final int color;
  const _Draft(this.name, this.color);
}

class _EditDialog extends StatefulWidget {
  final String title;
  final String initialName;
  final int initialColor;

  const _EditDialog({
    required this.title,
    required this.initialName,
    required this.initialColor,
  });

  @override
  State<_EditDialog> createState() => _EditDialogState();
}

class _EditDialogState extends State<_EditDialog> {
  late final TextEditingController _name =
      TextEditingController(text: widget.initialName);
  late int _color = widget.initialColor;
  String? _error;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  void _submit() {
    final v = _name.text.trim();
    if (v.isEmpty) {
      setState(() => _error = '请填写名称');
      return;
    }
    Navigator.of(context).pop(_Draft(v, _color));
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
        title: Text(widget.title,
            style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 17)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _name,
              autofocus: true,
              textInputAction: TextInputAction.done,
              onSubmitted: (_) => _submit(),
              decoration: InputDecoration(
                hintText: '例如：宠物、健身、话费',
                errorText: _error,
                isDense: true,
                border: const OutlineInputBorder(),
              ),
              style: const TextStyle(fontSize: 15),
            ),
            const SizedBox(height: 16),
            const Text('颜色',
                style: TextStyle(color: AppColors.inkSub, fontSize: 12)),
            const SizedBox(height: 8),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                for (final c in _palette)
                  GestureDetector(
                    onTap: () => setState(() => _color = c),
                    child: Container(
                      width: 30,
                      height: 30,
                      decoration: BoxDecoration(
                        color: Color(c),
                        borderRadius: BorderRadius.circular(9),
                        border: Border.all(
                          color: _color == c ? AppColors.ink : Colors.transparent,
                          width: 2,
                        ),
                      ),
                      child: _color == c
                          ? const Icon(Icons.check_rounded,
                              size: 15, color: Colors.white)
                          : null,
                    ),
                  ),
              ],
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('取消'),
          ),
          FilledButton(onPressed: _submit, child: const Text('保存')),
        ],
      );
}
