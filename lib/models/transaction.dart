enum TransactionType { income, expense, transfer }

/// Double-entry or single-entry financial record within the ledger.
class Transaction {
  final String id;
  final String title;
  final double amount;
  final TransactionType type;
  final String categoryId;
  final String accountId;
  final String? toAccountId;
  final DateTime timestamp;
  final String? note;
  final List<String> tags;
  final bool isTaxDeductible;

  const Transaction({
    required this.id,
    required this.title,
    required this.amount,
    required this.type,
    required this.categoryId,
    required this.accountId,
    this.toAccountId,
    required this.timestamp,
    this.note,
    this.tags = const [],
    this.isTaxDeductible = false,
  });

  bool get isIncome => type == TransactionType.income;
  bool get isExpense => type == TransactionType.expense;
  bool get isTransfer => type == TransactionType.transfer;

  Transaction copyWith({
    String? id,
    String? title,
    double? amount,
    TransactionType? type,
    String? categoryId,
    String? accountId,
    String? toAccountId,
    DateTime? timestamp,
    String? note,
    List<String>? tags,
    bool? isTaxDeductible,
  }) {
    return Transaction(
      id: id ?? this.id,
      title: title ?? this.title,
      amount: amount ?? this.amount,
      type: type ?? this.type,
      categoryId: categoryId ?? this.categoryId,
      accountId: accountId ?? this.accountId,
      toAccountId: toAccountId ?? this.toAccountId,
      timestamp: timestamp ?? this.timestamp,
      note: note ?? this.note,
      tags: tags ?? this.tags,
      isTaxDeductible: isTaxDeductible ?? this.isTaxDeductible,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'amount': amount,
      'type': type.name,
      'categoryId': categoryId,
      'accountId': accountId,
      'toAccountId': toAccountId,
      'timestamp': timestamp.toIso8601String(),
      'note': note,
      'tags': tags,
      'isTaxDeductible': isTaxDeductible,
    };
  }

  factory Transaction.fromMap(Map<String, dynamic> map) {
    return Transaction(
      id: map['id'] as String,
      title: map['title'] as String,
      amount: (map['amount'] as num).toDouble(),
      type: TransactionType.values.firstWhere(
        (e) => e.name == map['type'],
        orElse: () => TransactionType.expense,
      ),
      categoryId: map['categoryId'] as String,
      accountId: map['accountId'] as String,
      toAccountId: map['toAccountId'] as String?,
      timestamp: DateTime.parse(map['timestamp'] as String),
      note: map['note'] as String?,
      tags: List<String>.from(map['tags'] as List? ?? []),
      isTaxDeductible: map['isTaxDeductible'] as bool? ?? false,
    );
  }
}
