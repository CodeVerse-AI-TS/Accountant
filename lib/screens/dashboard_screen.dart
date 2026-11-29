import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../state/ledger_state.dart';
import '../widgets/balance_card.dart';
import '../widgets/transaction_tile.dart';
import '../services/export_service.dart';
import '../core/theme/app_theme.dart';
import 'add_transaction_modal.dart';

/// Primary dashboard landing view for financial metrics and recent ledger activity.
class DashboardScreen extends StatelessWidget {
  final LedgerState state;
  final VoidCallback onNavigateToTransactions;

  const DashboardScreen({
    super.key,
    required this.state,
    required this.onNavigateToTransactions,
  });

  void _exportCsv(BuildContext context) {
    final csv = ExportService.exportToCsv(state);
    Clipboard.setData(ClipboardData(text: csv));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Ledger exported to CSV and copied to clipboard!'),
        backgroundColor: AppTheme.emeraldGreen,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: state,
      builder: (context, _) {
        final recentTransactions = state.transactions.take(5).toList();

        return Scaffold(
          appBar: AppBar(
            title: const Text('Accountant'),
            actions: [
              IconButton(
                icon: const Icon(Icons.download_rounded),
                tooltip: 'Export CSV',
                onPressed: () => _exportCsv(context),
              ),
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              // Hero Balance Card
              BalanceCard(
                netWorth: state.netWorth,
                income: state.totalIncome,
                expenses: state.totalExpenses,
                currency: state.currency,
              ),
              const SizedBox(height: 24),

              // Quick Actions Bar
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildQuickAction(
                    context,
                    'Add Expense',
                    Icons.remove_rounded,
                    AppTheme.roseRed,
                    () => AddTransactionModal.show(context, state),
                  ),
                  _buildQuickAction(
                    context,
                    'Add Income',
                    Icons.add_rounded,
                    AppTheme.emeraldGreen,
                    () => AddTransactionModal.show(context, state),
                  ),
                  _buildQuickAction(
                    context,
                    'Export CSV',
                    Icons.table_view_rounded,
                    AppTheme.sapphireBlue,
                    () => _exportCsv(context),
                  ),
                ],
              ),
              const SizedBox(height: 28),

              // Recent Transactions Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'RECENT TRANSACTIONS',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.2,
                      color: AppTheme.slateTextSubtle,
                    ),
                  ),
                  TextButton(
                    onPressed: onNavigateToTransactions,
                    child: const Text('View All'),
                  ),
                ],
              ),
              const SizedBox(height: 8),

              if (recentTransactions.isEmpty)
                const Center(
                  child: Padding(
                    padding: EdgeInsets.all(40),
                    child: Text('No transactions recorded yet'),
                  ),
                )
              else
                ...recentTransactions.map((tx) {
                  final cat = state.getCategory(tx.categoryId);
                  final acc = state.getAccount(tx.accountId);
                  return TransactionTile(
                    transaction: tx,
                    category: cat,
                    account: acc,
                  );
                }),
            ],
          ),
          floatingActionButton: FloatingActionButton.extended(
            onPressed: () => AddTransactionModal.show(context, state),
            backgroundColor: AppTheme.primaryNavy,
            foregroundColor: Colors.white,
            icon: const Icon(Icons.add_rounded),
            label: const Text('New Entry', style: TextStyle(fontWeight: FontWeight.w700)),
          ),
        );
      },
    );
  }

  Widget _buildQuickAction(
    BuildContext context,
    String label,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: color.withOpacity(0.08),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withOpacity(0.18)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color, size: 18),
            const SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                color: color,
                fontWeight: FontWeight.w700,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
