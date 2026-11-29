import 'package:flutter/material.dart';

enum AccountType { bank, cash, creditCard, savings, investment }

/// Represents a financial holding account (Bank checking, Physical cash, Card, Savings).
class Account {
  final String id;
  final String name;
  final AccountType type;
  final double balance;
  final String currency;
  final String? last4;
  final int colorValue;
  final int iconCode;
  final bool isDefault;

  const Account({
    required this.id,
    required this.name,
    required this.type,
    required this.balance,
    this.currency = '\$',
    this.last4,
    this.colorValue = 0xFF0F172A,
    this.iconCode = 0xe040, // Icons.account_balance
    this.isDefault = false,
  });

  Color get color => Color(colorValue);
  IconData get icon => IconData(iconCode, fontFamily: 'MaterialIcons');

  bool get isLiability => type == AccountType.creditCard;

  Account copyWith({
    String? id,
    String? name,
    AccountType? type,
    double? balance,
    String? currency,
    String? last4,
    int? colorValue,
    int? iconCode,
    bool? isDefault,
  }) {
    return Account(
      id: id ?? this.id,
      name: name ?? this.name,
      type: type ?? this.type,
      balance: balance ?? this.balance,
      currency: currency ?? this.currency,
      last4: last4 ?? this.last4,
      colorValue: colorValue ?? this.colorValue,
      iconCode: iconCode ?? this.iconCode,
      isDefault: isDefault ?? this.isDefault,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'type': type.name,
      'balance': balance,
      'currency': currency,
      'last4': last4,
      'colorValue': colorValue,
      'iconCode': iconCode,
      'isDefault': isDefault,
    };
  }

  factory Account.fromMap(Map<String, dynamic> map) {
    return Account(
      id: map['id'] as String,
      name: map['name'] as String,
      type: AccountType.values.firstWhere(
        (e) => e.name == map['type'],
        orElse: () => AccountType.bank,
      ),
      balance: (map['balance'] as num).toDouble(),
      currency: map['currency'] as String? ?? '\$',
      last4: map['last4'] as String?,
      colorValue: map['colorValue'] as int? ?? 0xFF0F172A,
      iconCode: map['iconCode'] as int? ?? 0xe040,
      isDefault: map['isDefault'] as bool? ?? false,
    );
  }
}
