import 'package:flutter/material.dart';

import 'pages/goals_page.dart';
import 'pages/insights_page.dart';
import 'pages/transactions_page.dart';
import 'state.dart';
import 'theme.dart';

class AlexCashflowApp extends StatefulWidget {
  const AlexCashflowApp({super.key});

  @override
  State<AlexCashflowApp> createState() => _AlexCashflowAppState();
}

class _AlexCashflowAppState extends State<AlexCashflowApp> {
  final LedgerController _controller = LedgerController();

  @override
  void initState() {
    super.initState();
    _controller.init();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'Alex 现金流',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        // 放在 builder 而不是 home：这样 Navigator.push 出来的搜索页
        // 也在 LedgerScope 之下，能拿到同一份账本状态。
        builder: (context, child) => LedgerScope(
          controller: _controller,
          child: child ?? const SizedBox.shrink(),
        ),
        home: const HomeShell(),
      );
}

/// 三个一级入口。按设计上下文 ②，**默认落地页是流水明细**，
/// 分类汇总与攒钱目标各占一个入口，图表不是首页主角。
class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _index = 0;

  static const _pages = [
    TransactionsPage(),
    InsightsPage(),
    GoalsPage(),
  ];

  @override
  Widget build(BuildContext context) {
    final c = LedgerScope.of(context);
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: c.loading
            ? const Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CircularProgressIndicator(color: AppColors.primary),
                    SizedBox(height: 16),
                    Text('正在整理账本…',
                        style: TextStyle(color: AppColors.inkSub, fontSize: 13)),
                  ],
                ),
              )
            : c.fatalError != null
                ? _FatalView(c.fatalError!)
                : IndexedStack(index: _index, children: _pages),
      ),
      bottomNavigationBar: c.loading || c.fatalError != null
          ? null
          : NavigationBar(
              selectedIndex: _index,
              onDestinationSelected: (i) => setState(() => _index = i),
              backgroundColor: AppColors.surface,
              indicatorColor: AppColors.primarySoft,
              surfaceTintColor: Colors.transparent,
              elevation: 0,
              height: 68,
              labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
              destinations: const [
                NavigationDestination(
                  icon: Icon(Icons.receipt_long_outlined),
                  selectedIcon: Icon(Icons.receipt_long, color: AppColors.primary),
                  label: '流水',
                ),
                NavigationDestination(
                  icon: Icon(Icons.insert_chart_outlined_rounded),
                  selectedIcon:
                      Icon(Icons.insert_chart_rounded, color: AppColors.primary),
                  label: '分类',
                ),
                NavigationDestination(
                  icon: Icon(Icons.flag_outlined),
                  selectedIcon: Icon(Icons.flag, color: AppColors.primary),
                  label: '目标',
                ),
              ],
            ),
    );
  }
}

class _FatalView extends StatelessWidget {
  final String message;
  const _FatalView(this.message);

  @override
  Widget build(BuildContext context) => Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.error_outline, size: 42, color: AppColors.markRed),
              const SizedBox(height: 16),
              const Text('账本没能打开',
                  style: TextStyle(
                      color: AppColors.ink,
                      fontSize: 18,
                      fontWeight: FontWeight.w700)),
              const SizedBox(height: 8),
              Text(message,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                      color: AppColors.inkSub, fontSize: 12.5, height: 1.5)),
            ],
          ),
        ),
      );
}
