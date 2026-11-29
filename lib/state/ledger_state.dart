import 'package:flutter/foundation.dart';
import '../models/account.dart';
import '../models/category.dart';
import '../models/transaction.dart';
import '../models/budget.dart';
import '../data/seed_data.dart';

/// Central observable state manager for all ledger, accounts, and budget data.
class LedgerState extends ChangeNotifier {
  final List<Account> _accounts = [];
  final List<Category> _categories = [];
  final List<Transaction> _transactions = [];
  final List<Budget> _budgets = [];
  String _selectedCurrency = '\$';

  LedgerState() {
    _initDefaultData();
  }

  void _initDefaultData() {
    _accounts.addAll(SeedData.accounts);
    _categories.addAll(Category.defaults);
    _transactions.addAll(SeedData.transactions);
    _budgets.addAll(SeedData.budgets);
  }

  // Getters
  List<Account> get accounts => List.unmodifiable(_accounts);
  List<Category> get categories => List.unmodifiable(_categories);
  List<Transaction> get transactions => List.unmodifiable(_transactions);
  List<Budget> get budgets => List.unmodifiable(_budgets);
  String get currency => _selectedCurrency;

  // Financial Calculations
  double get totalAssets {
    return _accounts
        .where((a) => a.balance > 0)
        .fold(0.0, (sum, a) => sum + a.balance);
  }

  double get totalLiabilities {
    return _accounts
        .where((a) => a.balance < 0)
        .fold(0.0, (sum, a) => sum + a.balance.abs());
  }

  double get netWorth => totalAssets - totalLiabilities;

  double get totalIncome {
    return _transactions
        .where((t) => t.isIncome)
        .fold(0.0, (sum, t) => sum + t.amount);
  }

  double get totalExpenses {
    return _transactions
        .where((t) => t.isExpense)
        .fold(0.0, (sum, t) => sum + t.amount);
  }

  double get netCashFlow => totalIncome - totalExpenses;

  // Actions
  void addTransaction(Transaction tx) {
    _transactions.insert(0, tx);

    // Update account balances
    final accIdx = _accounts.indexWhere((a) => a.id == tx.accountId);
    if (accIdx != -1) {
      final acc = _accounts[accIdx];
      double newBal = acc.balance;
      if (tx.isIncome) {
        newBal += tx.amount;
      } else if (tx.isExpense) {
        newBal -= tx.amount;
      } else if (tx.isTransfer) {
        newBal -= tx.amount;
        if (tx.toAccountId != null) {
          final toIdx = _accounts.indexWhere((a) => a.id == tx.toAccountId);
          if (toIdx != -1) {
            _accounts[toIdx] = _accounts[toIdx].copyWith(
              balance: _accounts[toIdx].balance + tx.amount,
            );
          }
        }
      }
      _accounts[accIdx] = acc.copyWith(balance: newBal);
    }

    // Update budget spending if applicable
    if (tx.isExpense) {
      final bIdx = _budgets.indexWhere((b) => b.categoryId == tx.categoryId);
      if (bIdx != -1) {
        _budgets[bIdx] = _budgets[bIdx].copyWith(
          spent: _budgets[bIdx].spent + tx.amount,
        );
      }
    }

    notifyListeners();
  }

  void deleteTransaction(String id) {
    _transactions.removeWhere((t) => t.id == id);
    notifyListeners();
  }

  Category getCategory(String id) {
    return _categories.firstWhere(
      (c) => c.id == id,
      orElse: () => Category.defaults.first,
    );
  }

  Account getAccount(String id) {
    return _accounts.firstWhere(
      (a) => a.id == id,
      orElse: () => _accounts.first,
    );
  }

  Map<Category, double> getCategorySpending() {
    final Map<Category, double> map = {};
    for (final tx in _transactions.where((t) => t.isExpense)) {
      final cat = getCategory(tx.categoryId);
      map[cat] = (map[cat] ?? 0.0) + tx.amount;
    }
    return map;
  }

  void setCurrency(String newCurrency) {
    _selectedCurrency = newCurrency;
    notifyListeners();
  }
}
