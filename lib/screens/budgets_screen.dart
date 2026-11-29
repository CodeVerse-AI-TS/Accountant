import 'package:flutter/material.dart';
import '../state/ledger_state.dart';
import '../models/budget.dart';
import '../core/theme/app_theme.dart';
import '../core/utils/currency_formatter.dart';

/// Screen managing budget caps and spending thresholds per category.
class BudgetsScreen extends StatelessWidget {
  final LedgerState state;

  const BudgetsScreen({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: state,
      builder: (context, _) {
        final budgets = state.budgets;
        final totalBudget = budgets.fold(0.0, (sum, b) => sum + b.limit);
        final totalSpent = budgets.fold(0.0, (sum, b) => sum + b.spent);
        final overallProgress = totalBudget > 0 ? (totalSpent / totalBudget).clamp(0.0, 1.0) : 0.0;

        return Scaffold(
          appBar: AppBar(
            title: const Text('Budgets & Limits'),
          ),
          body: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              // Overall Cap Card
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppTheme.primaryNavy,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'MONTHLY SPENDING CAP',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1.2,
                          ),
                        ),
                        Text(
                          '${(overallProgress * 100).toInt()}% Used',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          CurrencyFormatter.format(totalSpent, symbol: state.currency, decimals: 0),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        Text(
                          'of ${CurrencyFormatter.format(totalBudget, symbol: state.currency, decimals: 0)}',
                          style: const TextStyle(
                            color: Colors.white60,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: LinearProgressIndicator(
                        value: overallProgress,
                        minHeight: 8,
                        backgroundColor: Colors.white.withOpacity(0.15),
                        valueColor: AlwaysStoppedAnimation<Color>(
                          overallProgress > 0.85 ? AppTheme.roseRed : AppTheme.emeraldGreen,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'CATEGORY BREAKDOWNS',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.2,
                  color: AppTheme.slateTextSubtle,
                ),
              ),
              const SizedBox(height: 12),
              ...budgets.map((b) => _buildBudgetCard(context, b)),
            ],
          ),
        );
      },
    );
  }

  Widget _buildBudgetCard(BuildContext context, Budget budget) {
    final cat = state.getCategory(budget.categoryId);
    final isOver = budget.isOverBudget;
    final isNear = budget.isNearLimit;
    final progressColor = isOver
        ? AppTheme.roseRed
        : (isNear ? AppTheme.amberGold : cat.color);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: Theme.of(context).brightness == Brightness.dark
              ? Colors.white.withOpacity(0.06)
              : AppTheme.slateBorder,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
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
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      cat.name,
                      style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
                    ),
                    Text(
                      isOver
                          ? 'Over by ${CurrencyFormatter.format(budget.spent - budget.limit, symbol: state.currency)}'
                          : '${CurrencyFormatter.format(budget.remaining, symbol: state.currency)} remaining',
                      style: TextStyle(
                        color: isOver ? AppTheme.roseRed : AppTheme.slateTextSubtle,
                        fontSize: 12,
                        fontWeight: isOver ? FontWeight.w600 : FontWeight.normal,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                '${CurrencyFormatter.format(budget.spent, symbol: state.currency, decimals: 0)} / ${CurrencyFormatter.format(budget.limit, symbol: state.currency, decimals: 0)}',
                style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: budget.progress > 1.0 ? 1.0 : budget.progress,
              minHeight: 6,
              backgroundColor: Colors.grey.withOpacity(0.12),
              valueColor: AlwaysStoppedAnimation<Color>(progressColor),
            ),
          ),
        ],
      ),
    );
  }
}
