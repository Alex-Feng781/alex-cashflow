import 'package:flutter/material.dart';

import '../../data/models/models.dart';
import '../../domain/category_dimension.dart';
import '../../domain/search.dart';
import '../../domain/stats.dart';
import '../state.dart';
import '../theme.dart';
import '../widgets/amount.dart';
import '../widgets/txn_tile.dart';

/// 第 10 点搜索：商户 / 商品说明 / 备注 / 分类 / 渠道 / 金额 / 日期子串，
/// 可叠加方向、三层分类、渠道、花呗筛选。中文子串匹配走纯 Dart 内存过滤。
///
/// 2026-12-01 口径：去掉「全部渠道」chip；「所有钱包」改为按层分三行
/// （主类别 / 副类别 / 支付方式），每行单选；方向行决定主/副行展示哪套选项。
class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TextEditingController _text = TextEditingController();
  TxnQuery _query = const TxnQuery();

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = LedgerScope.of(context);
    final catalog = c.catalog;
    final results = _query.apply(c.entries);
    final net = LedgerStats.netExpenseCents(results);

    // 方向决定主/副类别行展示哪一套选项；null（全部）默认按支出展示。
    final direction = _query.direction;
    final dirForCategory = (direction == Direction.income)
        ? CategoryDirection.income
        : CategoryDirection.expense;

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 12, 20, 8),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.arrow_back_rounded),
                    color: AppColors.ink,
                  ),
                  Expanded(
                    child: TextField(
                      controller: _text,
                      autofocus: true,
                      style: const TextStyle(color: AppColors.ink, fontSize: 14.5),
                      decoration: InputDecoration(
                        hintText: '搜商户、商品、备注、金额…',
                        hintStyle: const TextStyle(
                            color: AppColors.inkFaint, fontSize: 13.5),
                        filled: true,
                        fillColor: AppColors.surface,
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 12),
                        border: OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(AppDimens.radiusSmall),
                          borderSide: const BorderSide(color: AppColors.line),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(AppDimens.radiusSmall),
                          borderSide: const BorderSide(color: AppColors.line),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(AppDimens.radiusSmall),
                          borderSide:
                              const BorderSide(color: AppColors.primary),
                        ),
                        suffixIcon: _text.text.isEmpty
                            ? null
                            : IconButton(
                                onPressed: () {
                                  _text.clear();
                                  setState(() =>
                                      _query = _query.copyWith(text: ''));
                                },
                                icon: const Icon(Icons.close_rounded, size: 18),
                              ),
                      ),
                      onChanged: (v) =>
                          setState(() => _query = _query.copyWith(text: v)),
                    ),
                  ),
                ],
              ),
            ),
            // 方向行（支出 / 收入 / 退款 / 划转）。
            _filterRow([
              _chip('全部', _query.direction == null, () => _setDir(null)),
              for (final d in const [
                (Direction.expense, '支出'),
                (Direction.income, '收入'),
                (Direction.refund, '退款'),
                (Direction.transfer, '划转'),
              ])
                _chip(d.$2, _query.direction == d.$1, () => _setDir(d.$1)),
            ]),
            // 主类别行。
            _filterRow([
              _chip('主类别', _query.mainCategoryId == null,
                  () => _setMain(null)),
              for (final item in catalog.forDirection(
                  CategoryLayer.main, dirForCategory))
                _chip(item.name, _query.mainCategoryId == item.id,
                    () => _setMain(item.id)),
            ]),
            // 副类别行。
            _filterRow([
              _chip('副类别', _query.subCategoryId == null,
                  () => _setSub(null)),
              for (final item in catalog.forDirection(
                  CategoryLayer.sub, dirForCategory))
                _chip(item.name, _query.subCategoryId == item.id,
                    () => _setSub(item.id)),
            ]),
            // 支付方式行。
            _filterRow([
              _chip('支付方式', _query.methodId == null, () => _setMethod(null)),
              for (final item
                  in catalog.forDirection(CategoryLayer.method, dirForCategory))
                _chip(item.name, _query.methodId == item.id,
                    () => _setMethod(item.id)),
            ]),
            // 渠道行（去掉「全部渠道」，再点取消）。
            _filterRow([
              _chip('仅支付宝', _query.source == Source.alipay,
                  () => _setSource(_query.source == Source.alipay
                      ? null
                      : Source.alipay)),
              _chip('仅微信', _query.source == Source.wechat,
                  () => _setSource(_query.source == Source.wechat
                      ? null
                      : Source.wechat)),
              _chip('仅花呗', _query.onlyHuabei,
                  () => setState(() => _query = _query.copyWith(
                      onlyHuabei: !_query.onlyHuabei))),
            ]),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 4),
              child: Row(
                children: [
                  Text('${results.length} 笔结果',
                      style: const TextStyle(
                          color: AppColors.inkSub, fontSize: 12)),
                  const Spacer(),
                  Text('净支出 ${yuanText(net)}',
                      style: const TextStyle(
                          color: AppColors.inkSub, fontSize: 12)),
                ],
              ),
            ),
            Expanded(
              child: results.isEmpty
                  ? const Center(
                      child: Text('没有匹配的账目',
                          style: TextStyle(
                              color: AppColors.inkFaint, fontSize: 13)),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
                      itemCount: results.length,
                      itemBuilder: (context, i) {
                        final e = results[i];
                        final showHeader = i == 0 ||
                            results[i - 1].dayKey != e.dayKey;
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (showHeader)
                              Padding(
                                padding: const EdgeInsets.only(top: 12, bottom: 2),
                                child: Text(friendlyDay(e.dayKey),
                                    style: const TextStyle(
                                        color: AppColors.inkSub,
                                        fontSize: 11.5,
                                        fontWeight: FontWeight.w600)),
                              ),
                            TxnTile(entry: e),
                          ],
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  /// 一行水平滚动的筛选 chip。
  Widget _filterRow(List<Widget> children) => SizedBox(
        height: 42,
        child: ListView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 20),
          children: children,
        ),
      );

  void _setDir(Direction? d) =>
      setState(() => _query = _query.copyWith(direction: d));

  void _setMain(String? id) =>
      setState(() => _query = _query.copyWith(mainCategoryId: id));

  void _setSub(String? id) =>
      setState(() => _query = _query.copyWith(subCategoryId: id));

  void _setMethod(String? id) =>
      setState(() => _query = _query.copyWith(methodId: id));

  void _setSource(Source? s) =>
      setState(() => _query = _query.copyWith(source: s));

  Widget _chip(String label, bool selected, VoidCallback onTap) => Padding(
        padding: const EdgeInsets.only(right: 8),
        child: FilterChip(
          label: Text(label),
          selected: selected,
          onSelected: (_) => onTap(),
          showCheckmark: false,
          backgroundColor: AppColors.surface,
          selectedColor: AppColors.primarySoft,
          side: const BorderSide(color: AppColors.line),
          labelStyle: TextStyle(
            color: selected ? AppColors.primary : AppColors.inkSub,
            fontSize: 12,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
          ),
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
          materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
        ),
      );
}
