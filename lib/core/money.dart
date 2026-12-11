/// 金额工具：全局以「分」为单位的 [int]，禁止用 double 存金额。
///
/// 账单里的金额是「元」的字符串或数字，解析时按十进制字符串拆整数位与
/// 小数位，全程不经过浮点运算，避免 0.1+0.2 类误差。
class Money {
  final int cents;
  const Money(this.cents);

  /// 解析「元」→「分」。接受 `22.3`、`¥1,234.56`、`-9.00`。
  /// 小数超过 2 位时四舍五入（账单不会出现，保留兜底）。
  static int yuanToCents(Object? raw) {
    if (raw == null) {
      throw const FormatException('金额为空');
    }
    var s = raw.toString().trim();
    s = s.replaceAll(RegExp(r'[¥￥,，\s]'), '');
    if (s.isEmpty) throw FormatException('金额为空: $raw');

    var negative = false;
    if (s.startsWith('-') || s.startsWith('−')) {
      negative = true;
      s = s.substring(1);
    } else if (s.startsWith('+')) {
      s = s.substring(1);
    }

    if (!RegExp(r'^\d+(\.\d*)?$').hasMatch(s)) {
      throw FormatException('无法解析金额: $raw');
    }
    final parts = s.split('.');
    final yuan = int.parse(parts[0]);
    var frac = parts.length > 1 ? parts[1] : '';
    if (frac.length > 2) {
      final roundUp = int.parse(frac[2]) >= 5;
      frac = frac.substring(0, 2);
      var c = int.parse(frac.padRight(2, '0'));
      if (roundUp) c += 1;
      return (negative ? -1 : 1) * (yuan * 100 + c);
    }
    final cents = int.parse(frac.padRight(2, '0'));
    return (negative ? -1 : 1) * (yuan * 100 + cents);
  }

  /// 恒取正数；方向由 Direction 表达。
  static int absCents(Object? raw) => yuanToCents(raw).abs();

  static String formatYuan(int cents, {bool sign = false}) {
    final neg = cents < 0;
    final v = cents.abs();
    final yuan = v ~/ 100;
    final frac = (v % 100).toString().padLeft(2, '0');
    final prefix = neg ? '-' : (sign && cents > 0 ? '+' : '');
    return '$prefix$yuan.$frac';
  }

  /// 汇总用：整数累加，不经浮点。
  static int sum(Iterable<int> cents) => cents.fold(0, (a, b) => a + b);
}
