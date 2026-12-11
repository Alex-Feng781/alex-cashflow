# 现金流 · Cashflow

一个**纯本地**的个人记账 App。Flutter 写的，只出 Android APK，不联网、不上传、不注册账号——
账本就在你手机的 SQLite 里，卸载即删。

> 最初是作者给自己写的小工具，后来身边同学也有同样需求，就整理出来开源。
> 仓库里没有任何真实账单：不含示例账本，首次启动就是一个空账本。

---

## 它有什么

**记账**
- 金额、日期、事件（用途）、备注、付款对象都可以为空，不会因为漏填就不让你保存。
- 三层正交分类：**主类别 × 副类别 × 支付方式**，每层单选，每层也都可以留空（留空归入「其他」）。
- 三层分类都能自己增删改：改名、换色、删除；支出和收入两套独立。

**看账**
- 流水页默认只显示最近 7 天，想看更早的点「查看更早」，不会一屏铺满历史。
- 日历视图：每天一格，超过**日上限**标红，低于**日下限**只标蓝（不表扬也不预警）。
- 每笔账可点开看详情，也能直接编辑、删除（删除有二次确认）。
- 两张饼图分别按「主类别」「副类别」算占比，互不相加，不做金额拆分。
- 月度趋势用折线图。

**攒钱**
- 目标可以只是存钱罐（不设金额和截止日），也可以设目标金额 + 截止日。

**两套独立的阈值系统**（容易混淆，所以单独说）
- 日上限 / 日下限：**只决定日历格子标什么颜色**。
- 月预算：**只决定「这个月还剩多少钱」和日均可用**，不参与标色。
- 改其中一个，不影响另一个。

---

## 隐私

这不是口号，是可以验证的：

| 项 | 现状 |
|---|---|
| 网络权限 | **没有声明 `INTERNET`**。`AndroidManifest.xml` 里只有 Flutter 必需的 `PROCESS_TEXT` 查询。 |
| 账号 | 没有登录、没有云同步、没有埋点。 |
| 数据位置 | 应用私有目录下的 `alex_cashflow.sqlite`，只有本 App 能读。 |
| 上传 | 不传。所有账单、导出文件、真机截图都在 `.gitignore` 里，从未进过仓库。 |

代价是：**换手机或卸载重装，账本就没了**。目前还没有导出/导入（见「已知限制」）。

---

## 安装

去 [Releases](../../releases) 下载最新的 `cashflow-x.y.z.apk` 直接安装。

- 支持 **Android 8.0（API 24）及以上**，arm64。
- 需要允许「安装未知来源应用」。
- **HarmonyOS 5 / NEXT（纯血鸿蒙）装不了 APK**；本项目目前覆盖带 AOSP 兼容层的鸿蒙 4.x 和普通 Android。
- 自己 clone 源码构建出来的包，签名和 Release 里的不一样，**装不上，只能先卸载**——
  而卸载会把账本一起删掉。想保住数据就用 Release 的包覆盖升级。

---

## 从源码构建

### 前置

| 组件 | 版本 |
|---|---|
| Flutter | 3.47.x（stable） |
| Dart | 3.13.x（随 Flutter） |
| JDK | 17 |
| Android SDK | compileSdk 36 / build-tools 36 |

### 最简路径

```bash
git clone https://github.com/Alex-Feng781/alex-cashflow.git
cd alex-cashflow
flutter pub get
flutter build apk --release --target-platform android-arm64
```

产物在 `build/app/outputs/flutter-apk/app-release.apk`。

首次构建时 `assets/seed/` 里只有一个 `.gitkeep`，没有账单 CSV —— 这是**正常的**。
读取种子资产失败会被当作「没有种子」，App 以空账本启动，不会报错。

### Windows + 含中文的路径

如果项目放在中文目录下（比如 `D:\我的项目\现金流`），AGP 9.x 会拒绝应用插件，
Dart 的 AOT 快照也读不了这种路径下的 `app.dill`。仓库里的 `tool/build_apk.ps1`
就是绕这个坑用的：先把工程复制到纯 ASCII 的暂存目录，再在那里构建。

```powershell
powershell -ExecutionPolicy Bypass -File tool\build_apk.ps1
```

脚本顶部有两行是作者本机的绝对路径，**你需要先改成自己的**：

```powershell
$toolchain = 'H:\workbuddy\_toolchain'           # 你的 Flutter / JDK / Android SDK 根目录
$stageRoot = 'H:\workbuddy\alex_cashflow_build'  # 任意纯 ASCII 的临时目录
```

它还会从 Dart 的 native-asset 缓存里复用 `libsqlite3.so`，避免 `sqlite3` 包在网络受限时下载失败。
缓存为空时这一步自动跳过，交给 `flutter pub get` 自己下载。

改了数据库表定义（`lib/data/database/schema.dart`）之后，要重新生成 `database.g.dart`：

```powershell
powershell -ExecutionPolicy Bypass -File tool\gen_database.ps1
```

**不要在中文目录里直接跑 `dart run build_runner`**，AOT 编译会以 exit 78 失败。

### 两个构建开关

| 命令 | 产物 |
|---|---|
| `tool\build_apk.ps1` | **自用包**：保留 `assets/seed/` 里的账单、用 debug 签名，方便本机覆盖升级 |
| `tool\build_apk.ps1 -Public` | **分发包**：删掉账单 CSV、加 `PUBLIC_BUILD` 定义、用 release 密钥签名 |

`PUBLIC_BUILD` 只影响两件事：不设账本起算日（别人补记旧账不会被静默过滤掉），
以及日上限改用 100 元这种更宽松的默认值。

发布签名需要自己在 `android/` 下建 `key.properties` 指向一个 `.jks`；
`build.gradle.kts` 会读它，读不到就回落 debug 签名，保证别人 clone 下来能直接跑。

---

## 测试

```bash
dart test                    # 纯 Dart 领域层，不需要设备
flutter test test_flutter/   # 涉及 dart:ui 的用例（自绘图标几何等）
```

领域层是纯 Dart、不 import `flutter`，所以阈值、预算、统计、分类切片、搜索、
导入归一化这些逻辑都能在没有模拟器的情况下测。

测试里**没有任何真实账单**：种子资产相关用例用的是 5 条合成假数据，
断言的是解析口径（表头扫描、`/` 中性、已退款、渠道标签、幂等去重），
不是某个人的账本笔数。

---

## 结构

```
lib/core/           金额工具（一律整数分，禁浮点）+ 默认值
lib/domain/         纯 Dart 领域层：日阈值 / 月预算 / 统计 / 分类 / 搜索 / 配色
lib/data/models/    统一记录、账户、钱包模型
lib/data/database/  drift 表定义 + onUpgrade 迁移 + Repository
lib/data/importers/ 支付宝 / 微信 / 银行卡账单适配器（解析层就绪，UI 未接）
lib/data/seed/      种子资产解析
lib/ui/             主题 token、状态、三个一级页面、自绘图表与通用组件
tool/               APK 构建、真机检测、账单脱敏导出脚本
test/ test_flutter/ 单测
```

几个刻意的选择：

- **金额全是 `int` 分**。不用 `double`——浮点尾数在记账里是灾难。
- **图表全部 `CustomPaint` 自绘**，没引图表库，省得跟着大版本升级修打包。
- **配色收敛到两处**：`lib/ui/theme.dart` 的全局 token 和 `lib/domain/category_palette.dart`
  的分类八色。页面里不写 `Color(0x...)`，换肤只改这两个文件。
- **迁移只增不删**。`schemaVersion` 已经走到 7，`onUpgrade` 里每条旧迁移都得留着——
  有人从 v3 升上来要一步步走完。drift 不会自动加列，补列靠 `_ensureColumn()`：
  先查 `PRAGMA table_info` 再 `ALTER`，可重复执行。

---

## 已知限制

- **不能导入账单**。解析层（支付宝 CSV、微信 XLSX）和去重对账已写完并有测试，
  但「选文件」没接进 UI：GBK 运行时解码、文件选择器、XLSX 读取都还缺。
- **没有导出/备份**。换机只能重新记。这是接下来最该补的一块。
- **只有 Android**，且只打 arm64。
- **界面截图暂缺**。仓库里不放真机截图——那些截图带真实商户和金额。
  计划用空账本重拍后放到 `docs/`。
- 分类**不能拖拽排序**，目前只能增删改色。
- 桌面图标还是 Flutter 默认的蓝色 Flutter 标。
- 单币种（人民币）；没有多币种、多账本、共享、记账提醒。

---

## 贡献

Issue 和 PR 都欢迎。改领域层逻辑请顺手补一条 `test/` 用例——那层是纯 Dart，几秒跑完。
动表结构记得同时改 `onUpgrade` 并升 `schemaVersion`，否则已经装上的人升级会崩。

---

## 许可证

[MIT](LICENSE)。想改成自己的版本、去掉作者名字、商用，都可以，不用问。
