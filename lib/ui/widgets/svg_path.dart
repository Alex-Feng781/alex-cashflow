library;

import 'dart:math' as math;
import 'dart:ui';

/// 极简 SVG path 解析器：只覆盖图标绘制用到的命令子集。
///
/// 支持 `M m L l H h V v C c S s A a Z z`。
/// 不支持 `Q T`（本项目图标不用二次曲线）、不支持多次弧链的隐式闭合差异。
///
/// 这样图标路径可以按设计稿里的 SVG 字符串逐字粘贴，省掉手写 `Path` 的转写误差；
/// 也和既有「图表全部 CustomPaint 自绘、不引 flutter_svg」的约定一致。
final _tokenRe = RegExp(r'[MmLlHhVvCcSsAaZz]|-?\d*\.?\d+(?:[eE][-+]?\d+)?');
final _isCmdRe = RegExp(r'^[MmLlHhVvCcSsAaZz]$');

/// 把 SVG `d` 字符串解析成 24×24 坐标系里的 [Path]。
Path svgPath(String d) {
  final path = Path();
  final t = _tokenRe.allMatches(d).map((m) => m.group(0)!).toList();
  var i = 0;
  var cmd = '';
  // 当前点、子路径起点、上一条三次曲线的第二控制点（供 S/s 反射）。
  double cx = 0, cy = 0, sx = 0, sy = 0;
  double? pc2x, pc2y;

  double next() => double.parse(t[i++]);
  bool isCmd(String s) => _isCmdRe.hasMatch(s);

  while (i < t.length) {
    if (isCmd(t[i])) {
      cmd = t[i++];
    } else if (cmd.isEmpty) {
      break;
    }
    if (i > t.length) break;

    switch (cmd) {
      case 'M':
      case 'm':
        final rel = cmd == 'm';
        cx = rel ? cx + next() : next();
        cy = rel ? cy + next() : next();
        path.moveTo(cx, cy);
        sx = cx;
        sy = cy;
        pc2x = pc2y = null;
        // SVG 语义：moveto 之后的额外坐标组按 lineto 处理。
        cmd = rel ? 'l' : 'L';
      case 'L':
      case 'l':
        final rel = cmd == 'l';
        cx = rel ? cx + next() : next();
        cy = rel ? cy + next() : next();
        path.lineTo(cx, cy);
        pc2x = pc2y = null;
      case 'H':
      case 'h':
        cx = cmd == 'h' ? cx + next() : next();
        path.lineTo(cx, cy);
        pc2x = pc2y = null;
      case 'V':
      case 'v':
        cy = cmd == 'v' ? cy + next() : next();
        path.lineTo(cx, cy);
        pc2x = pc2y = null;
      case 'C':
      case 'c':
        final rel = cmd == 'c';
        final x1 = rel ? cx + next() : next();
        final y1 = rel ? cy + next() : next();
        final x2 = rel ? cx + next() : next();
        final y2 = rel ? cy + next() : next();
        final x = rel ? cx + next() : next();
        final y = rel ? cy + next() : next();
        path.cubicTo(x1, y1, x2, y2, x, y);
        pc2x = x2;
        pc2y = y2;
        cx = x;
        cy = y;
      case 'S':
      case 's':
        final rel = cmd == 's';
        final x1 = pc2x == null ? cx : 2 * cx - pc2x;
        final y1 = pc2y == null ? cy : 2 * cy - pc2y;
        final x2 = rel ? cx + next() : next();
        final y2 = rel ? cy + next() : next();
        final x = rel ? cx + next() : next();
        final y = rel ? cy + next() : next();
        path.cubicTo(x1, y1, x2, y2, x, y);
        pc2x = x2;
        pc2y = y2;
        cx = x;
        cy = y;
      case 'A':
      case 'a':
        final rel = cmd == 'a';
        final rx = next();
        final ry = next();
        final rot = next();
        final large = next() != 0;
        final sweep = next() != 0;
        final x = rel ? cx + next() : next();
        final y = rel ? cy + next() : next();
        if (rx == 0 || ry == 0) {
          path.lineTo(x, y);
        } else {
          path.arcToPoint(
            Offset(x, y),
            radius: Radius.elliptical(rx, ry),
            rotation: rot * math.pi / 180,
            largeArc: large,
            clockwise: sweep,
          );
        }
        pc2x = pc2y = null;
        cx = x;
        cy = y;
      case 'Z':
      case 'z':
        path.close();
        cx = sx;
        cy = sy;
        pc2x = pc2y = null;
        // close 后必须紧跟新指令，否则会原地死循环。
        cmd = '';
    }

    if (cmd.isEmpty && i < t.length && !isCmd(t[i])) break;
  }
  return path;
}
