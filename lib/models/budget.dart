/// Budget threshold tracking against a specific category.
class Budget {
  final String id;
  final String categoryId;
  final double limit;
  final double spent;
  final String period;
  final double warningThreshold; // e.g. 0.80 for 80%

  const Budget({
    required this.id,
    required this.categoryId,
    required this.limit,
    this.spent = 0.0,
    this.period = 'Monthly',
    this.warningThreshold = 0.85,
  });

  double get progress => limit > 0 ? (spent / limit).clamp(0.0, 1.5) : 0.0;
  double get remaining => (limit - spent).clamp(0.0, double.infinity);
  bool get isOverBudget => spent > limit;
  bool get isNearLimit => progress >= warningThreshold && !isOverBudget;

  Budget copyWith({
    String? id,
    String? categoryId,
    double? limit,
    double? spent,
    String? period,
    double? warningThreshold,
  }) {
    return Budget(
      id: id ?? this.id,
      categoryId: categoryId ?? this.categoryId,
      limit: limit ?? this.limit,
      spent: spent ?? this.spent,
      period: period ?? this.period,
      warningThreshold: warningThreshold ?? this.warningThreshold,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'categoryId': categoryId,
      'limit': limit,
      'spent': spent,
      'period': period,
      'warningThreshold': warningThreshold,
    };
  }

  factory Budget.fromMap(Map<String, dynamic> map) {
    return Budget(
      id: map['id'] as String,
      categoryId: map['categoryId'] as String,
      limit: (map['limit'] as num).toDouble(),
      spent: (map['spent'] as num?)?.toDouble() ?? 0.0,
      period: map['period'] as String? ?? 'Monthly',
      warningThreshold: (map['warningThreshold'] as num?)?.toDouble() ?? 0.85,
    );
  }
}
