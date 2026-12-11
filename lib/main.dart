import 'package:flutter/material.dart';

import 'ui/home_shell.dart';

/// 阶段 3 正式入口：默认落地页是流水明细，分类与目标各占一个一级入口。
/// 账本只读本地；首次启动从 assets 里的脱敏种子账单建库，
/// 数据库不可用时自动降级为只读内存账本，不会白屏。
void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const AlexCashflowApp());
}
