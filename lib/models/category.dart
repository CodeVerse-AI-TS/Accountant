import 'package:flutter/material.dart';

enum CategoryType { expense, income }

/// Financial classification for incoming and outgoing ledger transactions.
class Category {
  final String id;
  final String name;
  final CategoryType type;
  final int iconCode;
  final int colorValue;
  final bool isCustom;

  const Category({
    required this.id,
    required this.name,
    required this.type,
    required this.iconCode,
    required this.colorValue,
    this.isCustom = false,
  });

  Color get color => Color(colorValue);
  IconData get icon => IconData(iconCode, fontFamily: 'MaterialIcons');

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'type': type.name,
      'iconCode': iconCode,
      'colorValue': colorValue,
      'isCustom': isCustom,
    };
  }

  factory Category.fromMap(Map<String, dynamic> map) {
    return Category(
      id: map['id'] as String,
      name: map['name'] as String,
      type: CategoryType.values.firstWhere(
        (e) => e.name == map['type'],
        orElse: () => CategoryType.expense,
      ),
      iconCode: map['iconCode'] as int,
      colorValue: map['colorValue'] as int,
      isCustom: map['isCustom'] as bool? ?? false,
    );
  }

  /// System default standard accounting categories
  static const List<Category> defaults = [
    // Income
    Category(
      id: 'cat_salary',
      name: 'Salary & Wages',
      type: CategoryType.income,
      iconCode: 0xe040, // account_balance
      colorValue: 0xFF10B981,
    ),
    Category(
      id: 'cat_freelance',
      name: 'Freelance & Consulting',
      type: CategoryType.income,
      iconCode: 0xe395, // laptop
      colorValue: 0xFF3B82F6,
    ),
    Category(
      id: 'cat_investment',
      name: 'Dividends & Capital Gains',
      type: CategoryType.income,
      iconCode: 0xf0203, // trending_up
      colorValue: 0xFF8B5CF6,
    ),

    // Expenses
    Category(
      id: 'cat_food',
      name: 'Food & Dining',
      type: CategoryType.expense,
      iconCode: 0xe532, // restaurant
      colorValue: 0xFFF59E0B,
    ),
    Category(
      id: 'cat_housing',
      name: 'Rent & Mortgage',
      type: CategoryType.expense,
      iconCode: 0xe318, // home
      colorValue: 0xFFEF4444,
    ),
    Category(
      id: 'cat_transport',
      name: 'Transit & Fuel',
      type: CategoryType.expense,
      iconCode: 0xe1d7, // directions_car
      colorValue: 0xFF06B6D4,
    ),
    Category(
      id: 'cat_utilities',
      name: 'Bills & Utilities',
      type: CategoryType.expense,
      iconCode: 0xe3ab, // bolt
      colorValue: 0xFF6366F1,
    ),
    Category(
      id: 'cat_shopping',
      name: 'Shopping & Gear',
      type: CategoryType.expense,
      iconCode: 0xe59c, // shopping_bag
      colorValue: 0xFFEC4899,
    ),
    Category(
      id: 'cat_health',
      name: 'Medical & Wellness',
      type: CategoryType.expense,
      iconCode: 0xe3d9, // local_hospital
      colorValue: 0xFF14B8A6,
    ),
  ];
}
