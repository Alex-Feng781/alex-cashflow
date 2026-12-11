/// 改版 v3：三个正交的分类维度。
///
/// 一笔账 = 主类别 ×1 + 副类别 ×1 + 支付方式 ×1，每层单选，三层都可为「无」。
/// 与旧的「钱包 → 类别」两级不同：这里三层**互不相加**，两张饼图各按全额算。
///
/// 纯 Dart、无 IO，可单测。数据来源是数据库 `category_dim` 表：
/// [CategoryDimCatalog] 是**可实例化**的内存快照，由 repository 从库加载后
/// 喂给 UI / 统计层；[seeds] 是首次播种的初值，也可在没有数据库时兜底。
library;

import 'category_palette.dart';

/// 三个分类层。
enum CategoryLayer { main, sub, method }

/// 分类层适用的方向。支付方式 method 对收支通用（both）。
enum CategoryDirection { expense, income, both }

/// 单个分类项。
class CategoryItem {
  final String id;
  final CategoryLayer layer;
  final CategoryDirection direction;
  final String name;
  final int sortOrder;
  final int colorValue;
  final bool isBuiltin;

  const CategoryItem({
    required this.id,
    required this.layer,
    required this.direction,
    required this.name,
    required this.sortOrder,
    required this.colorValue,
    this.isBuiltin = false,
  });

  CategoryItem copyWith({String? name, int? sortOrder, int? colorValue}) =>
      CategoryItem(
        id: id,
        layer: layer,
        direction: direction,
        name: name ?? this.name,
        sortOrder: sortOrder ?? this.sortOrder,
        colorValue: colorValue ?? this.colorValue,
        isBuiltin: isBuiltin,
      );
}

/// 三层分类目录（内存快照）。由数据库 `category_dim` 表加载而来，
/// 支持增删改、排序、配色；[byId] / [inLayer] 是实例方法。
class CategoryDimCatalog {
  final List<CategoryItem> _items;

  /// 空目录（无分类项）。
  const CategoryDimCatalog([this._items = const []]);

  /// 用初值种子构造（首次播种 / 无库兜底）。
  CategoryDimCatalog.seeded() : _items = List.unmodifiable(seeds);

  /// 从任意分类项列表构造，内部按 sortOrder 稳定排序。
  CategoryDimCatalog.from(Iterable<CategoryItem> items)
      : _items = List.unmodifiable(
          items.toList()..sort((a, b) {
            final l = a.layer.index.compareTo(b.layer.index);
            if (l != 0) return l;
            final d = a.direction.index.compareTo(b.direction.index);
            if (d != 0) return d;
            return a.sortOrder.compareTo(b.sortOrder);
          }),
        );

  int get length => _items.length;

  List<CategoryItem> get all => List.unmodifiable(_items);

  static CategoryLayer layerFrom(String code) => switch (code) {
        'main' => CategoryLayer.main,
        'sub' => CategoryLayer.sub,
        'method' => CategoryLayer.method,
        _ => throw ArgumentError('未知分类层: $code'),
      };

  static CategoryDirection directionFrom(String code) => switch (code) {
        'expense' => CategoryDirection.expense,
        'income' => CategoryDirection.income,
        'both' => CategoryDirection.both,
        _ => throw ArgumentError('未知分类方向: $code'),
      };

  /// 三层分类初值（与 database.dart 的 `_seedCategoryDim` 保持一致）。
  ///
  /// 颜色一律取自 [CategoryPalette]，改色只改那一处（外加一条迁移）。
  static const List<CategoryItem> seeds = [
    // 支出主类别
    CategoryItem(id: 'main_expense_饮食', layer: CategoryLayer.main,
        direction: CategoryDirection.expense, name: '饮食', sortOrder: 0,
        colorValue: CategoryPalette.food, isBuiltin: true),
    CategoryItem(id: 'main_expense_购物', layer: CategoryLayer.main,
        direction: CategoryDirection.expense, name: '购物', sortOrder: 1,
        colorValue: CategoryPalette.shopping, isBuiltin: true),
    CategoryItem(id: 'main_expense_交通', layer: CategoryLayer.main,
        direction: CategoryDirection.expense, name: '交通', sortOrder: 2,
        colorValue: CategoryPalette.transport, isBuiltin: true),
    CategoryItem(id: 'main_expense_住宿', layer: CategoryLayer.main,
        direction: CategoryDirection.expense, name: '住宿', sortOrder: 3,
        colorValue: CategoryPalette.lodging, isBuiltin: true),
    // 支出副类别
    CategoryItem(id: 'sub_expense_旅游', layer: CategoryLayer.sub,
        direction: CategoryDirection.expense, name: '旅游', sortOrder: 0,
        colorValue: CategoryPalette.subTravel, isBuiltin: true),
    CategoryItem(id: 'sub_expense_恋爱', layer: CategoryLayer.sub,
        direction: CategoryDirection.expense, name: '恋爱', sortOrder: 1,
        colorValue: CategoryPalette.subLove, isBuiltin: true),
    CategoryItem(id: 'sub_expense_日常生活', layer: CategoryLayer.sub,
        direction: CategoryDirection.expense, name: '日常生活', sortOrder: 2,
        colorValue: CategoryPalette.subDaily, isBuiltin: true),
    // 收入主类别
    CategoryItem(id: 'main_income_奖学金', layer: CategoryLayer.main,
        direction: CategoryDirection.income, name: '奖学金', sortOrder: 0,
        colorValue: CategoryPalette.scholarship, isBuiltin: true),
    CategoryItem(id: 'main_income_生活费', layer: CategoryLayer.main,
        direction: CategoryDirection.income, name: '生活费', sortOrder: 1,
        colorValue: CategoryPalette.allowance, isBuiltin: true),
    CategoryItem(id: 'main_income_科研奖金', layer: CategoryLayer.main,
        direction: CategoryDirection.income, name: '科研奖金', sortOrder: 2,
        colorValue: CategoryPalette.research, isBuiltin: true),
    // 收入副类别
    CategoryItem(id: 'sub_income_父母', layer: CategoryLayer.sub,
        direction: CategoryDirection.income, name: '父母', sortOrder: 0,
        colorValue: CategoryPalette.subParent, isBuiltin: true),
    CategoryItem(id: 'sub_income_学校', layer: CategoryLayer.sub,
        direction: CategoryDirection.income, name: '学校', sortOrder: 1,
        colorValue: CategoryPalette.subSchool, isBuiltin: true),
    CategoryItem(id: 'sub_income_课题组', layer: CategoryLayer.sub,
        direction: CategoryDirection.income, name: '课题组', sortOrder: 2,
        colorValue: CategoryPalette.subLab, isBuiltin: true),
    CategoryItem(id: 'sub_income_公司', layer: CategoryLayer.sub,
        direction: CategoryDirection.income, name: '公司', sortOrder: 3,
        colorValue: CategoryPalette.subCompany, isBuiltin: true),
    CategoryItem(id: 'sub_income_工资', layer: CategoryLayer.sub,
        direction: CategoryDirection.income, name: '工资', sortOrder: 4,
        colorValue: CategoryPalette.subSalary, isBuiltin: true),
    // 支付方式（收支共用）
    CategoryItem(id: 'method_both_微信', layer: CategoryLayer.method,
        direction: CategoryDirection.both, name: '微信', sortOrder: 0,
        colorValue: CategoryPalette.wechat, isBuiltin: true),
    CategoryItem(id: 'method_both_支付宝', layer: CategoryLayer.method,
        direction: CategoryDirection.both, name: '支付宝', sortOrder: 1,
        colorValue: CategoryPalette.alipay, isBuiltin: true),
  ];

  /// 按 id 查分类项；未命中返回 null（对应「无」）。
  CategoryItem? byId(String? id) {
    if (id == null) return null;
    for (final c in _items) {
      if (c.id == id) return c;
    }
    return null;
  }

  /// 某一层的全部分类项（按 sortOrder 排序）。
  List<CategoryItem> inLayer(
    CategoryLayer layer, {
    CategoryDirection? direction,
  }) {
    final out = _items
        .where((c) =>
            c.layer == layer &&
            (direction == null || c.direction == direction))
        .toList()
      ..sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
    return out;
  }

  /// 某一方向（支出/收入）下、某层的全部分类项；method 层用 both 匹配。
  List<CategoryItem> forDirection(
    CategoryLayer layer,
    CategoryDirection direction,
  ) {
    final out = _items
        .where((c) =>
            c.layer == layer &&
            (c.direction == direction || c.direction == CategoryDirection.both))
        .toList()
      ..sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
    return out;
  }
}
