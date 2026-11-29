import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/main.dart';
import 'package:flutter_application_1/state/ledger_state.dart';
import 'package:flutter_application_1/models/transaction.dart';
import 'package:flutter_application_1/services/export_service.dart';

void main() {
  group('Ledger Accounting Math Tests', () {
    test('Calculates total assets, liabilities, and net worth accurately', () {
      final state = LedgerState();
      expect(state.totalAssets, greaterThan(0.0));
      expect(state.totalLiabilities, greaterThan(0.0));
      expect(state.netWorth, equals(state.totalAssets - state.totalLiabilities));
    });

    test('Adding an income transaction increments source account balance', () {
      final state = LedgerState();
      final initialBal = state.accounts.first.balance;
      const deposit = 1500.00;

      state.addTransaction(
        Transaction(
          id: 'test_tx_1',
          title: 'Consulting Retainer',
          amount: deposit,
          type: TransactionType.income,
          categoryId: 'cat_salary',
          accountId: state.accounts.first.id,
          timestamp: DateTime.now(),
        ),
      );

      final updatedBal = state.accounts.first.balance;
      expect(updatedBal, equals(initialBal + deposit));
    });

    test('Adding an expense transaction decrements source account balance', () {
      final state = LedgerState();
      final initialBal = state.accounts.first.balance;
      const expense = 250.00;

      state.addTransaction(
        Transaction(
          id: 'test_tx_2',
          title: 'Team Coffee',
          amount: expense,
          type: TransactionType.expense,
          categoryId: 'cat_food',
          accountId: state.accounts.first.id,
          timestamp: DateTime.now(),
        ),
      );

      final updatedBal = state.accounts.first.balance;
      expect(updatedBal, equals(initialBal - expense));
    });

    test('ExportService generates valid CSV headers and data rows', () {
      final state = LedgerState();
      final csv = ExportService.exportToCsv(state);
      expect(csv, contains('TransactionID,Date,Title,Type,Category,Account,Amount,Currency,TaxDeductible,Note'));
      expect(csv, contains('Enterprise Software Retainer'));
    });
  });

  group('UI Smoke Test', () {
    testWidgets('Accountant app boots and displays Net Worth card', (WidgetTester tester) async {
      final state = LedgerState();
      await tester.pumpWidget(AccountantApp(state: state));
      await tester.pumpAndSettle();

      expect(find.text('NET WORTH'), findsOneWidget);
      expect(find.text('Income'), findsOneWidget);
      expect(find.text('Expenses'), findsOneWidget);
    });
  });
}
