import 'package:test/test.dart';

import 'package:alex_cashflow/domain/category_dimension.dart';

void main() {
  // 用初值种子构造一个目录实例，验证实例方法。
  final catalog = CategoryDimCatalog.seeded();

  group('三层分类 · 三个正交维度', () {
    test('初值种子：支出主类别 4 项，名称与顺序正确', () {
      final main = catalog.inLayer(CategoryLayer.main,
          direction: CategoryDirection.expense);
      expect(main.map((c) => c.name).toList(),
          ['饮食', '购物', '交通', '住宿']);
    });

    test('初值种子：支出副类别 3 项', () {
      final sub = catalog.inLayer(CategoryLayer.sub,
          direction: CategoryDirection.expense);
      expect(sub.map((c) => c.name).toList(),
          ['旅游', '恋爱', '日常生活']);
    });

    test('支付方式对收支通用（direction = both）', () {
      final method = catalog.inLayer(CategoryLayer.method);
      expect(method.map((c) => c.name).toList(), ['微信', '支付宝']);
      expect(method.every((c) => c.direction == CategoryDirection.both),
          isTrue);
    });

    test('收入有自己的主/副类别，与支出分开', () {
      final incMain = catalog.inLayer(CategoryLayer.main,
          direction: CategoryDirection.income);
      expect(incMain.map((c) => c.name).toList(),
          ['奖学金', '生活费', '科研奖金']);

      final incSub = catalog.inLayer(CategoryLayer.sub,
          direction: CategoryDirection.income);
      expect(incSub.map((c) => c.name).toList(),
          ['父母', '学校', '课题组', '公司', '工资']);
    });

    test('按 id 查项：命中返回名称，未命中（无）返回 null', () {
      expect(catalog.byId('main_expense_饮食')?.name, '饮食');
      expect(catalog.byId(null), isNull);
      expect(catalog.byId('不存在'), isNull);
    });

    test('forDirection：method 层按 both 匹配到收支两个方向', () {
      final method = catalog.forDirection(CategoryLayer.method,
          CategoryDirection.expense);
      expect(method.map((c) => c.name).toList(), ['微信', '支付宝']);
    });

    test('from 构造按 sortOrder 排序，且保持不破坏原列表', () {
      const b = CategoryItem(
          id: 'x', layer: CategoryLayer.sub,
          direction: CategoryDirection.expense, name: 'B', sortOrder: 2,
          colorValue: 0xFF000000);
      const a = CategoryItem(
          id: 'y', layer: CategoryLayer.sub,
          direction: CategoryDirection.expense, name: 'A', sortOrder: 0,
          colorValue: 0xFF000000);
      final c = CategoryDimCatalog.from([b, a]);
      expect(c.inLayer(CategoryLayer.sub,
          direction: CategoryDirection.expense).map((e) => e.name).toList(),
          ['A', 'B']);
    });
  });
}
