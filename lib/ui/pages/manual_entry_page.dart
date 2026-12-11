import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/money.dart';
import '../../data/models/models.dart';
import '../../domain/category_dimension.dart';
import '../../domain/ledger_entry.dart';
import '../state.dart';
import '../theme.dart';

/// 记账 / 改账表单（P5 + 2026-12-02 编辑）。
///
/// 一笔账 = 日期 + 金额 + 主类别×1 + 副类别×1 + 支付方式×1，三层都可为「无」。
/// 文字三项都可为无：事件（原「用途」）、备注、付款对象/转账人。
/// 传 [editing] 即为编辑模式，与新增共用同一套表单（用户 2026-12-02 确认）。
class ManualEntryPage extends StatefulWidget {
  /// 非空 = 编辑这一笔；null = 新增。
  final LedgerEntry? editing;

  const ManualEntryPage({super.key, this.editing});

  @override
  State<ManualEntryPage> createState() => _ManualEntryPageState();
}

class _ManualEntryPageState extends State<ManualEntryPage> {
  final _formKey = GlobalKey<FormState>();
  final _amountController = TextEditingController();
  final _amountFocus = FocusNode();
  final _purposeController = TextEditingController();
  final _noteController = TextEditingController();
  final _counterpartyController = TextEditingController();

  bool _expense = true; // true = 支出，false = 收入
  DateTime _date = DateTime.now();
  String? _mainId;
  String? _subId;
  String? _methodId;

  bool get _isEdit => widget.editing != null;

  @override
  void initState() {
    super.initState();
    final e = widget.editing;
    if (e == null) return;
    _expense = e.direction != Direction.income;
    _date = e.occurredAt;
    _mainId = e.mainCategoryId;
    _subId = e.subCategoryId;
    _methodId = e.methodId;
    _amountController.text = _yuanText(e.amountCents);
    _purposeController.text = e.purpose ?? '';
    _noteController.text = e.note ?? '';
    _counterpartyController.text = e.counterparty ?? '';
  }

  /// 分转元文本，走整数运算避免浮点尾数（金额一律 int 分）。
  static String _yuanText(int cents) =>
      '${cents ~/ 100}.${(cents % 100).toString().padLeft(2, '0')}';

  @override
  void dispose() {
    _amountController.dispose();
    _amountFocus.dispose();
    _purposeController.dispose();
    _noteController.dispose();
    _counterpartyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = LedgerScope.of(context);
    final catalog = c.catalog;
    final dir = _expense ? CategoryDirection.expense : CategoryDirection.income;

    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        backgroundColor: AppColors.bg,
        foregroundColor: AppColors.ink,
        elevation: 0,
        title: Text(_isEdit ? '改一笔' : '记一笔',
            style: const TextStyle(
                color: AppColors.ink,
                fontSize: 20,
                fontWeight: FontWeight.w700)),
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
            children: [
              // 支出 / 收入切换
              SegmentedButton<bool>(
                segments: const [
                  ButtonSegment(value: true, label: Text('支出')),
                  ButtonSegment(value: false, label: Text('收入')),
                ],
                selected: {_expense},
                onSelectionChanged: (s) => setState(() {
                  _expense = s.first;
                  _mainId = null;
                  _subId = null;
                }),
                showSelectedIcon: false,
                style: SegmentedButton.styleFrom(
                  backgroundColor: AppColors.surfaceAlt,
                  selectedBackgroundColor: _expense
                      ? AppColors.primarySoft
                      : AppColors.accentSoft,
                  selectedForegroundColor:
                      _expense ? AppColors.primary : AppColors.ink,
                  foregroundColor: AppColors.inkSub,
                  side: BorderSide.none,
                  minimumSize: const Size(0, 42),
                  textStyle: const TextStyle(
                      fontSize: 14, fontWeight: FontWeight.w600),
                ),
              ),
              const SizedBox(height: 20),

              // 金额
              _fieldLabel('金额'),
              TextFormField(
                controller: _amountController,
                focusNode: _amountFocus,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                textInputAction: TextInputAction.next,
                style: const TextStyle(
                    color: AppColors.ink,
                    fontSize: 24,
                    fontWeight: FontWeight.w800),
                decoration: _inputDecoration(
                  hint: '0.00',
                  prefixText: '¥ ',
                ),
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
                ],
                validator: (v) {
                  final t = (v ?? '').trim();
                  if (t.isEmpty) return '请输入金额';
                  final cents = _tryParseYuan(t);
                  if (cents == null || cents <= 0) return '金额无效';
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // 日期
              _fieldLabel('日期'),
              InkWell(
                onTap: () => _pickDate(context),
                borderRadius: BorderRadius.circular(AppDimens.radiusSmall),
                child: InputDecorator(
                  decoration: _inputDecoration(
                    hint: '选择日期',
                    suffixIcon:
                        const Icon(Icons.calendar_month_outlined, size: 18),
                  ),
                  child: Text(
                    '${_date.year} 年 ${_date.month} 月 ${_date.day} 日',
                    style: const TextStyle(color: AppColors.ink, fontSize: 15),
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // 主类别
              _CategoryPicker(
                label: '主类别',
                items: catalog.forDirection(CategoryLayer.main, dir),
                selectedId: _mainId,
                onChanged: (id) => setState(() => _mainId = id),
              ),
              const SizedBox(height: 16),

              // 副类别
              _CategoryPicker(
                label: '副类别',
                items: catalog.forDirection(CategoryLayer.sub, dir),
                selectedId: _subId,
                onChanged: (id) => setState(() => _subId = id),
              ),
              const SizedBox(height: 16),

              // 支付方式（收入侧叫「收入来源」）
              _CategoryPicker(
                label: _expense ? '支付方式' : '收入来源',
                items: catalog.forDirection(CategoryLayer.method, dir),
                selectedId: _methodId,
                onChanged: (id) => setState(() => _methodId = id),
              ),
              const SizedBox(height: 16),

              // 事件：流水列表的标题就用这个字段（原「用途」改名）
              _fieldLabel('事件（可无）'),
              TextFormField(
                controller: _purposeController,
                textInputAction: TextInputAction.next,
                style: const TextStyle(color: AppColors.ink, fontSize: 15),
                decoration: _inputDecoration(hint: '例如：午餐、地铁、礼物…'),
              ),
              const SizedBox(height: 16),

              // 备注：只在详情里显示，不参与标题
              _fieldLabel('备注（可无）'),
              TextFormField(
                controller: _noteController,
                textInputAction: TextInputAction.next,
                minLines: 1,
                maxLines: 3,
                style: const TextStyle(color: AppColors.ink, fontSize: 15),
                decoration:
                    _inputDecoration(hint: '补充说明，例如：和室友 AA、用券后实付'),
              ),
              const SizedBox(height: 16),

              // 付款对象 / 转账人
              _fieldLabel(_expense ? '付款对象（可无）' : '转账人（可无）'),
              TextFormField(
                controller: _counterpartyController,
                textInputAction: TextInputAction.done,
                onFieldSubmitted: (_) => _submit(),
                style: const TextStyle(color: AppColors.ink, fontSize: 15),
                decoration: _inputDecoration(
                    hint: _expense ? '例如：某某超市' : '例如：爸爸'),
              ),
              const SizedBox(height: 28),

              FilledButton(
                onPressed: () => _submit(),
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14)),
                ),
                child: Text(_isEdit ? '保存修改' : '保存',
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.w700)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  int? _tryParseYuan(String raw) {
    try {
      return Money.yuanToCents(raw);
    } on FormatException {
      return null;
    }
  }

  Widget _fieldLabel(String text) => Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Text(text,
            style: const TextStyle(
                color: AppColors.inkSub, fontSize: 12.5)),
      );

  InputDecoration _inputDecoration({String? hint, String? prefixText, Widget? suffixIcon}) =>
      InputDecoration(
        hintText: hint,
        prefixText: prefixText,
        suffixIcon: suffixIcon,
        hintStyle: const TextStyle(color: AppColors.inkFaint, fontSize: 14),
        filled: true,
        fillColor: AppColors.surface,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppDimens.radiusSmall),
          borderSide: const BorderSide(color: AppColors.line),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppDimens.radiusSmall),
          borderSide: const BorderSide(color: AppColors.line),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppDimens.radiusSmall),
          borderSide: const BorderSide(color: AppColors.primary),
        ),
      );

  Future<void> _pickDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(2026, 12, 1),
      lastDate: DateTime(2030, 12, 31),
    );
    if (picked != null) setState(() => _date = picked);
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final cents = _tryParseYuan(_amountController.text.trim())!;
    final c = LedgerScope.of(context);
    final dir = _expense ? Direction.expense : Direction.income;
    final purpose = _purposeController.text.trim();
    final note = _noteController.text.trim();
    final counterparty = _counterpartyController.text.trim();

    if (_isEdit) {
      await c.updateEntry(
        widget.editing!.id,
        direction: dir,
        occurredAt: _date,
        amountCents: cents,
        mainCategoryId: _mainId,
        subCategoryId: _subId,
        methodId: _methodId,
        purpose: purpose,
        note: note,
        counterparty: counterparty,
      );
    } else {
      await c.addManualEntry(
        direction: dir,
        occurredAt: _date,
        amountCents: cents,
        mainCategoryId: _mainId,
        subCategoryId: _subId,
        methodId: _methodId,
        purpose: purpose,
        counterparty: counterparty,
      );
    }
    if (!mounted) return;
    Navigator.of(context).pop();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(_isEdit
            ? '已保存修改'
            : (_expense ? '已记一笔支出' : '已记一笔收入')),
        duration: const Duration(seconds: 1),
        backgroundColor: AppColors.ink,
      ),
    );
  }
}

/// 单层分类选择器：横向滚动的单选 chip，「无」= 不选。
class _CategoryPicker extends StatelessWidget {
  final String label;
  final List<CategoryItem> items;
  final String? selectedId;
  final ValueChanged<String?> onChanged;

  const _CategoryPicker({
    required this.label,
    required this.items,
    required this.selectedId,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Text(label,
                style: const TextStyle(
                    color: AppColors.inkSub, fontSize: 12.5)),
          ),
          SizedBox(
            height: 40,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                _chip('无', selectedId == null, () => onChanged(null)),
                for (final item in items)
                  _chip(item.name, selectedId == item.id,
                      () => onChanged(item.id)),
              ],
            ),
          ),
        ],
      );

  Widget _chip(String name, bool selected, VoidCallback onTap) => Padding(
        padding: const EdgeInsets.only(right: 8),
        child: FilterChip(
          label: Text(name),
          selected: selected,
          onSelected: (_) => onTap(),
          showCheckmark: false,
          backgroundColor: AppColors.surface,
          selectedColor: AppColors.primarySoft,
          side: const BorderSide(color: AppColors.line),
          labelStyle: TextStyle(
            color: selected ? AppColors.primary : AppColors.inkSub,
            fontSize: 13,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
          ),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
        ),
      );
}
