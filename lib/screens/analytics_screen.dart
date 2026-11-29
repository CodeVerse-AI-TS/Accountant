import 'package:flutter/material.dart';
import '../state/ledger_state.dart';
import '../core/theme/app_theme.dart';
import '../core/utils/currency_formatter.dart';

/// Financial analytics and reporting view.
class AnalyticsScreen extends StatelessWidget {
  final LedgerState state;

  const AnalyticsScreen({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: state,
      builder: (context, _) {
        final spendingMap = state.getCategorySpending();
        final totalExpenses = state.totalExpenses;
        final taxDeductibleTotal = state.transactions
            .where((t) => t.isExpense && t.isTaxDeductible)
            .fold(0.0, (sum, t) => sum + t.amount);

        final savingsRate = state.totalIncome > 0
            ? ((state.totalIncome - state.totalExpenses) / state.totalIncome * 100).clamp(-100.0, 100.0)
            : 0.0;

        return Scaffold(
          appBar: AppBar(
            title: const Text('Financial Analytics'),
          ),
          body: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              // Profit Margin / Savings Card
              Row(
                children: [
                  Expanded(
                    child: _buildMetricCard(
                      'SAVINGS RATE',
                      '${savingsRate.toStringAsFixed(1)}%',
                      savingsRate >= 0 ? AppTheme.emeraldGreen : AppTheme.roseRed,
                      Icons.insights_rounded,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildMetricCard(
                      'TAX WRITE-OFFS',
                      CurrencyFormatter.format(taxDeductibleTotal, symbol: state.currency, decimals: 0),
                      AppTheme.amberGold,
                      Icons.receipt_long_rounded,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              const Text(
                'EXPENSES BY CATEGORY',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.2,
                  color: AppTheme.slateTextSubtle,
                ),
              ),
              const SizedBox(height: 12),

              if (spendingMap.isEmpty)
                const Center(
                  child: Padding(
                    padding: EdgeInsets.all(32),
                    child: Text('No expense data recorded yet'),
                  ),
                )
              else
                ...spendingMap.entries.map((entry) {
                  final cat = entry.key;
                  final spent = entry.value;
                  final percentage = totalExpenses > 0 ? (spent / totalExpenses) : 0.0;

                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Theme.of(context).cardTheme.color,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: Theme.of(context).brightness == Brightness.dark
                            ? Colors.white.withOpacity(0.06)
                            : AppTheme.slateBorder,
                      ),
                    ),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 36,
                              height: 36,
                              decoration: BoxDecoration(
                                color: cat.color.withOpacity(0.12),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Icon(cat.icon, color: cat.color, size: 20),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                cat.name,
                                style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
                              ),
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  CurrencyFormatter.format(spent, symbol: state.currency),
                                  style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
                                ),
                                Text(
                                  '${(percentage * 100).toStringAsFixed(1)}%',
                                  style: const TextStyle(
                                    fontSize: 11,
                                    color: AppTheme.slateTextSubtle,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(6),
                          child: LinearProgressIndicator(
                            value: percentage,
                            minHeight: 6,
                            backgroundColor: Colors.grey.withOpacity(0.12),
                            valueColor: AlwaysStoppedAnimation<Color>(cat.color),
                          ),
                        ),
                      ],
                    ),
                  );
                }),
            ],
          ),
        );
      },
    );
  }

  Widget _buildMetricCard(String title, String value, Color color, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.0,
                  color: AppTheme.slateTextSubtle,
                ),
              ),
              Icon(icon, size: 16, color: color),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
