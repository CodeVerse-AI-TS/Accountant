import 'package:flutter/material.dart';
import '../state/ledger_state.dart';
import '../models/account.dart';
import '../core/theme/app_theme.dart';
import '../core/utils/currency_formatter.dart';

/// Screen listing all holding accounts and liquidity balances.
class AccountsScreen extends StatelessWidget {
  final LedgerState state;

  const AccountsScreen({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: state,
      builder: (context, _) {
        final accounts = state.accounts;

        return Scaffold(
          appBar: AppBar(
            title: const Text('Holding Accounts'),
          ),
          body: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              // Liquidity Summary Card
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppTheme.sapphireBlue.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppTheme.sapphireBlue.withOpacity(0.2)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Column(
                      children: [
                        const Text(
                          'TOTAL ASSETS',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1,
                            color: AppTheme.slateTextSubtle,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          CurrencyFormatter.format(state.totalAssets, symbol: state.currency, decimals: 0),
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                            color: AppTheme.emeraldGreen,
                          ),
                        ),
                      ],
                    ),
                    Container(height: 30, width: 1, color: Colors.grey.withOpacity(0.3)),
                    Column(
                      children: [
                        const Text(
                          'LIABILITIES',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1,
                            color: AppTheme.slateTextSubtle,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          CurrencyFormatter.format(state.totalLiabilities, symbol: state.currency, decimals: 0),
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                            color: AppTheme.roseRed,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'YOUR WALLETS & ACCOUNTS',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.2,
                  color: AppTheme.slateTextSubtle,
                ),
              ),
              const SizedBox(height: 12),
              ...accounts.map((acc) => _buildAccountCard(context, acc)),
            ],
          ),
        );
      },
    );
  }

  Widget _buildAccountCard(BuildContext context, Account acc) {
    final isNegative = acc.balance < 0;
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
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: acc.color.withOpacity(0.12),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(acc.icon, color: acc.color, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      acc.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                      ),
                    ),
                    if (acc.isDefault)
                      Container(
                        margin: const EdgeInsets.only(left: 6),
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: AppTheme.primaryNavy.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: const Text(
                          'DEFAULT',
                          style: TextStyle(fontSize: 9, fontWeight: FontWeight.w800),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  acc.last4 != null ? '•••• ${acc.last4}' : acc.type.name.toUpperCase(),
                  style: const TextStyle(
                    color: AppTheme.slateTextSubtle,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          Text(
            CurrencyFormatter.format(acc.balance, symbol: acc.currency),
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w800,
              color: isNegative ? AppTheme.roseRed : null,
            ),
          ),
        ],
      ),
    );
  }
}
