import '../models/transaction.dart';
import '../state/ledger_state.dart';

/// Accounting export utility for spreadsheets and tax filings.
class ExportService {
  ExportService._();

  /// Converts the ledger transactions into standard CSV format.
  static String exportToCsv(LedgerState state) {
    final buffer = StringBuffer();
    // CSV Header
    buffer.writeln('TransactionID,Date,Title,Type,Category,Account,Amount,Currency,TaxDeductible,Note');

    for (final tx in state.transactions) {
      final cat = state.getCategory(tx.categoryId).name;
      final acc = state.getAccount(tx.accountId).name;
      final dateStr = tx.timestamp.toIso8601String().split('T').first;
      final safeTitle = _escapeCsv(tx.title);
      final safeNote = _escapeCsv(tx.note ?? '');

      buffer.writeln(
        '${tx.id},$dateStr,"$safeTitle",${tx.type.name},"$cat","$acc",${tx.amount.toStringAsFixed(2)},${state.currency},${tx.isTaxDeductible},"$safeNote"',
      );
    }

    return buffer.toString();
  }

  static String _escapeCsv(String value) {
    return value.replaceAll('"', '""');
  }
}
