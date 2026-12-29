import 'package:flutter/material.dart';

import '../features/history/history_screen.dart';
import '../features/home/home_screen.dart';
import '../features/report_guide/report_guide_screen.dart';

/// The frame of the app: a top bar, the current tab and the bottom bar.
class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _tab = 0;

  static const _titles = ['ScamSathi', 'History', 'Get help'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_titles[_tab])),
      // IndexedStack keeps each tab alive when you switch away from it.
      body: IndexedStack(
        index: _tab,
        children: const [HomeScreen(), HistoryScreen(), ReportGuideScreen()],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (index) => setState(() => _tab = index),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.history), label: 'History'),
          NavigationDestination(icon: Icon(Icons.help), label: 'Get help'),
        ],
      ),
    );
  }
}
