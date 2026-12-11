import 'package:test/test.dart';

import 'package:alex_cashflow/domain/saving_goal.dart';

void main() {
  group('SavingGoal 可空态', () {
    test('金额与截止日都有 → 完整进度计算', () {
      final g = SavingGoal(
        id: 'a',
        name: '上海',
        targetCents: 200000,
        deadline: DateTime.now().add(const Duration(days: 120)),
        savedCents: 50000,
      );
      expect(g.hasTarget, true);
      expect(g.hasDeadline, true);
      expect(g.progressRatio, closeTo(0.25, 0.001));
      expect(g.daysLeft, isNotNull);
      expect(g.daysLeft! >= 119 && g.daysLeft! <= 120, true);
      expect(g.monthlyNeeded, isNotNull);
      expect(g.monthlyNeeded, greaterThan(0));
    });

    test('目标金额空 → 无进度、无月均，纯存钱罐', () {
      final g = SavingGoal(
        id: 'b',
        name: '存钱罐',
        targetCents: null,
        deadline: DateTime.now().add(const Duration(days: 30)),
        savedCents: 12300,
      );
      expect(g.hasTarget, false);
      expect(g.progressRatio, 0);
      expect(g.reached, false);
      expect(g.monthlyNeeded, isNull); // 无金额 → 无月均
    });

    test('截止日空 → 无倒计时、无月均', () {
      final g = SavingGoal(
        id: 'c',
        name: '长期',
        targetCents: 100000,
        deadline: null,
        savedCents: 0,
      );
      expect(g.hasDeadline, false);
      expect(g.daysLeft, isNull);
      expect(g.monthlyNeeded, isNull);
      expect(g.deadlineLabel, '');
    });

    test('金额与截止日都空 → 合法，只累计', () {
      final g = SavingGoal(
        id: 'd',
        name: '自由存',
        targetCents: null,
        deadline: null,
        savedCents: 500,
      );
      expect(g.hasTarget, false);
      expect(g.hasDeadline, false);
      expect(g.daysLeft, isNull);
      expect(g.monthlyNeeded, isNull);
      expect(g.progressRatio, 0);
    });

    test('已超额 → ratio 封顶 1、reached 为真', () {
      final g = SavingGoal(
        id: 'e',
        name: '超额',
        targetCents: 10000,
        deadline: DateTime.now().add(const Duration(days: 10)),
        savedCents: 15000,
      );
      expect(g.reached, true);
      expect(g.progressRatio, 1);
      expect(g.monthlyNeeded, 0);
    });

    test('目标金额为 0 → 视为未设，ratio 0', () {
      final g = SavingGoal(
        id: 'f',
        name: '零额',
        targetCents: 0,
        deadline: null,
        savedCents: 0,
      );
      expect(g.progressRatio, 0);
    });

    test('截止日已过期 → daysLeft 负数、无月均', () {
      final g = SavingGoal(
        id: 'g',
        name: '过期',
        targetCents: 100000,
        deadline: DateTime.now().subtract(const Duration(days: 5)),
        savedCents: 0,
      );
      expect(g.daysLeft, isNotNull);
      expect(g.daysLeft! < 0, true);
      expect(g.monthlyNeeded, isNull);
    });
  });
}
