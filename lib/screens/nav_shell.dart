import 'package:flutter/material.dart';
import '../state/ledger_state.dart';
import 'dashboard_screen.dart';
import 'transactions_screen.dart';
import 'budgets_screen.dart';
import 'accounts_screen.dart';
import 'analytics_screen.dart';
import '../core/theme/app_theme.dart';

/// Bottom navigation shell hosting all five accounting views.
class NavShell extends StatefulWidget {
  final LedgerState state;

  const NavShell({super.key, required this.state});

  @override
  State<NavShell> createState() => _NavShellState();
}

class _NavShellState extends State<NavShell> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final screens = [
      DashboardScreen(
        state: widget.state,
        onNavigateToTransactions: () => setState(() => _currentIndex = 1),
      ),
      TransactionsScreen(state: widget.state),
      BudgetsScreen(state: widget.state),
      AccountsScreen(state: widget.state),
      AnalyticsScreen(state: widget.state),
    ];

    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: screens,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (idx) => setState(() => _currentIndex = idx),
        indicatorColor: AppTheme.primaryNavy.withOpacity(0.12),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.dashboard_outlined),
            selectedIcon: Icon(Icons.dashboard_rounded, color: AppTheme.primaryNavy),
            label: 'Dashboard',
          ),
          NavigationDestination(
            icon: Icon(Icons.receipt_long_outlined),
            selectedIcon: Icon(Icons.receipt_long_rounded, color: AppTheme.primaryNavy),
            label: 'Ledger',
          ),
          NavigationDestination(
            icon: Icon(Icons.pie_chart_outline_rounded),
            selectedIcon: Icon(Icons.pie_chart_rounded, color: AppTheme.primaryNavy),
            label: 'Budgets',
          ),
          NavigationDestination(
            icon: Icon(Icons.account_balance_outlined),
            selectedIcon: Icon(Icons.account_balance_rounded, color: AppTheme.primaryNavy),
            label: 'Accounts',
          ),
          NavigationDestination(
            icon: Icon(Icons.insights_outlined),
            selectedIcon: Icon(Icons.insights_rounded, color: AppTheme.primaryNavy),
            label: 'Analytics',
          ),
        ],
      ),
    );
  }
}
