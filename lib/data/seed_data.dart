import '../models/account.dart';
import '../models/category.dart';
import '../models/transaction.dart';
import '../models/budget.dart';

/// Prepopulated realistic accounting ledger for initial launch and demonstration.
class SeedData {
  SeedData._();

  static List<Account> get accounts => [
    const Account(
      id: 'acc_chase',
      name: 'Chase Operating Checking',
      type: AccountType.bank,
      balance: 18450.75,
      currency: '\$',
      last4: '4192',
      colorValue: 0xFF0F172A,
      iconCode: 0xe040,
      isDefault: true,
    ),
    const Account(
      id: 'acc_amex',
      name: 'Amex Business Platinum',
      type: AccountType.creditCard,
      balance: -1640.20,
      currency: '\$',
      last4: '1008',
      colorValue: 0xFF3B82F6,
      iconCode: 0xe19f, // credit_card
    ),
    const Account(
      id: 'acc_savings',
      name: 'High Yield Treasury Vault',
      type: AccountType.savings,
      balance: 45200.00,
      currency: '\$',
      last4: '8834',
      colorValue: 0xFF10B981,
      iconCode: 0xe58f, // savings
    ),
    const Account(
      id: 'acc_cash',
      name: 'Petty Cash Safe',
      type: AccountType.cash,
      balance: 620.00,
      currency: '\$',
      colorValue: 0xFFF59E0B,
      iconCode: 0xe481, // payments
    ),
  ];

  static List<Transaction> get transactions {
    final now = DateTime.now();
    return [
      Transaction(
        id: 'tx_01',
        title: 'Enterprise Software Retainer',
        amount: 8500.00,
        type: TransactionType.income,
        categoryId: 'cat_freelance',
        accountId: 'acc_chase',
        timestamp: now.subtract(const Duration(hours: 3)),
        note: 'Invoice #2026-88 paid by Acme Corp',
        tags: const ['invoice', 'consulting'],
      ),
      Transaction(
        id: 'tx_02',
        title: 'AWS Cloud Infrastructure',
        amount: 420.50,
        type: TransactionType.expense,
        categoryId: 'cat_utilities',
        accountId: 'acc_amex',
        timestamp: now.subtract(const Duration(days: 1, hours: 2)),
        note: 'Monthly server & DB cluster billing',
        tags: const ['infrastructure', 'tax_deductible'],
        isTaxDeductible: true,
      ),
      Transaction(
        id: 'tx_03',
        title: 'Office Downtown Lease',
        amount: 2200.00,
        type: TransactionType.expense,
        categoryId: 'cat_housing',
        accountId: 'acc_chase',
        timestamp: now.subtract(const Duration(days: 2)),
        note: 'Monthly commercial rental fee',
        tags: const ['rent'],
      ),
      Transaction(
        id: 'tx_04',
        title: 'Executive Client Dinner',
        amount: 185.40,
        type: TransactionType.expense,
        categoryId: 'cat_food',
        accountId: 'acc_amex',
        timestamp: now.subtract(const Duration(days: 3)),
        note: 'Sprint retrospective with stakeholders',
        tags: const ['client', 'dinner'],
        isTaxDeductible: true,
      ),
      Transaction(
        id: 'tx_05',
        title: 'Quarterly Vanguard Dividends',
        amount: 1450.25,
        type: TransactionType.income,
        categoryId: 'cat_investment',
        accountId: 'acc_savings',
        timestamp: now.subtract(const Duration(days: 5)),
        note: 'Q3 S&P index portfolio yield distribution',
        tags: const ['dividends'],
      ),
      Transaction(
        id: 'tx_06',
        title: 'Ergonomic Standing Desk',
        amount: 680.00,
        type: TransactionType.expense,
        categoryId: 'cat_shopping',
        accountId: 'acc_amex',
        timestamp: now.subtract(const Duration(days: 7)),
        note: 'Workspace upgrade',
        tags: const ['equipment'],
        isTaxDeductible: true,
      ),
    ];
  }

  static List<Budget> get budgets => const [
    Budget(
      id: 'bg_food',
      categoryId: 'cat_food',
      limit: 1200.00,
      spent: 640.20,
    ),
    Budget(
      id: 'bg_housing',
      categoryId: 'cat_housing',
      limit: 2500.00,
      spent: 2200.00,
    ),
    Budget(
      id: 'bg_utilities',
      categoryId: 'cat_utilities',
      limit: 800.00,
      spent: 420.50,
    ),
    Budget(
      id: 'bg_shopping',
      categoryId: 'cat_shopping',
      limit: 1000.00,
      spent: 680.00,
    ),
  ];
}
