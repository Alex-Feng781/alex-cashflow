import 'package:flutter/services.dart' show rootBundle;

import 'seed_loader.dart';

/// 首次启动要加载的账单资产。
///
/// **资产是可选的**：开发期用 `tool/` 脚本从真实账单生成两份 CSV，它们含真实
/// 商户名与单号，被 `.gitignore` 排除、只打进自己的机器包。对外分发的包不带这两份
/// 文件，此时本函数返回空 bundle，App 以空账本启动——不报错、不白屏。
///
/// 逻辑全在纯 Dart 的 [loadSeedFromTexts]，这样 `dart test` 不需要 dart:ui
/// 也能覆盖整条双源导入链路。
Future<SeedBundle> loadSeedAsset() async {
  const names = ['alipay_reconcile.csv', 'wechat_reconcile.csv'];
  final files = <({String name, String text})>[];
  for (final name in names) {
    try {
      files
          .add((name: name, text: await rootBundle.loadString('assets/seed/$name')));
    } on Object {
      // 该渠道的资产不存在：跳过。两份都缺 = 空账本，属于正常路径。
    }
  }
  return loadSeedFromTexts(files);
}
