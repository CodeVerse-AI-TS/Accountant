import 'package:flutter/material.dart';
import '../state/ledger_state.dart';
import '../models/transaction.dart';
import '../widgets/transaction_tile.dart';
import '../core/theme/app_theme.dart';
import '../core/utils/currency_formatter.dart';
import 'add_transaction_modal.dart';

/// Full searchable and filterable ledger transaction log.
class TransactionsScreen extends StatefulWidget {
  final LedgerState state;

  const TransactionsScreen({super.key, required this.state});

  @override
  State<TransactionsScreen> createState() => _TransactionsScreenState();
}

class _TransactionsScreenState extends State<TransactionsScreen> {
  final _searchController = TextEditingController();
  String _filter = 'All'; // 'All', 'Income', 'Expense', 'Tax'

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: widget.state,
      builder: (context, _) {
        final query = _searchController.text.toLowerCase().trim();

        final filtered = widget.state.transactions.where((tx) {
          final cat = widget.state.getCategory(tx.categoryId);
          final matchesQuery = query.isEmpty ||
              tx.title.toLowerCase().contains(query) ||
              cat.name.toLowerCase().contains(query) ||
              (tx.note?.toLowerCase().contains(query) ?? false);

          if (!matchesQuery) return false;

          if (_filter == 'Income') return tx.isIncome;
          if (_filter == 'Expense') return tx.isExpense;
          if (_filter == 'Tax') return tx.isTaxDeductible;

          return true;
        }).toList();

        final totalFilteredSum = filtered.fold(0.0, (sum, tx) {
          if (tx.isIncome) return sum + tx.amount;
          if (tx.isExpense) return sum - tx.amount;
          return sum;
        });

        return Scaffold(
          appBar: AppBar(
            title: const Text('Ledger Transactions'),
            actions: [
              IconButton(
                icon: const Icon(Icons.add_rounded),
                onPressed: () => AddTransactionModal.show(context, widget.state),
              ),
            ],
          ),
          body: Column(
            children: [
              // Search & Filter Header
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                child: TextField(
                  controller: _searchController,
                  onChanged: (_) => setState(() {}),
                  decoration: InputDecoration(
                    hintText: 'Search payees, categories, or notes...',
                    prefixIcon: const Icon(Icons.search_rounded),
                    suffixIcon: _searchController.text.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear_rounded),
                            onPressed: () {
                              _searchController.clear();
                              setState(() {});
                            },
                          )
                        : null,
                    filled: true,
                    fillColor: Theme.of(context).cardTheme.color,
                    contentPadding: const EdgeInsets.symmetric(vertical: 0),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(
                        color: Theme.of(context).brightness == Brightness.dark
                            ? Colors.white12
                            : AppTheme.slateBorder,
                      ),
                    ),
                  ),
                ),
              ),

              // Filter Chips
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
                child: Row(
                  children: ['All', 'Income', 'Expense', 'Tax'].map((f) {
                    final isSelected = _filter == f;
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        label: Text(f),
                        selected: isSelected,
                        selectedColor: AppTheme.primaryNavy,
                        labelStyle: TextStyle(
                          color: isSelected ? Colors.white : null,
                          fontWeight: isSelected ? FontWeight.w700 : FontWeight.normal,
                        ),
                        onSelected: (selected) {
                          if (selected) setState(() => _filter = f);
                        },
                      ),
                    );
                  }).toList(),
                ),
              ),

              // Match Count & Running Net
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${filtered.length} RECORDS FOUND',
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.slateTextSubtle,
                        letterSpacing: 1,
                      ),
                    ),
                    Text(
                      'Net: ${CurrencyFormatter.format(totalFilteredSum, symbol: widget.state.currency, showSign: true)}',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: totalFilteredSum >= 0 ? AppTheme.emeraldGreen : AppTheme.roseRed,
                      ),
                    ),
                  ],
                ),
              ),

              // List
              Expanded(
                child: filtered.isEmpty
                    ? const Center(
                        child: Text('No transactions match your search filter'),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                        itemCount: filtered.length,
                        itemBuilder: (context, index) {
                          final tx = filtered[index];
                          final cat = widget.state.getCategory(tx.categoryId);
                          final acc = widget.state.getAccount(tx.accountId);

                          return Dismissible(
                            key: Key(tx.id),
                            direction: DismissDirection.endToStart,
                            background: Container(
                              margin: const EdgeInsets.symmetric(vertical: 5),
                              decoration: BoxDecoration(
                                color: AppTheme.roseRed,
                                borderRadius: BorderRadius.circular(16),
                              ),
                              alignment: Alignment.centerRight,
                              padding: const EdgeInsets.only(right: 20),
                              child: const Icon(Icons.delete_forever_rounded, color: Colors.white),
                            ),
                            onDismissed: (_) {
                              widget.state.deleteTransaction(tx.id);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text('Removed ${tx.title}')),
                              );
                            },
                            child: TransactionTile(
                              transaction: tx,
                              category: cat,
                              account: acc,
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        );
      },
    );
  }
}
