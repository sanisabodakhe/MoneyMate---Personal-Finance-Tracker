import 'package:flutter/material.dart';

class Category {
  final String name;
  final IconData icon;
  final Color color;

  Category({
    required this.name,
    required this.icon,
    required this.color,
  });

  static final List<Category> incomeCategories = [
    Category(
      name: 'Salary',
      icon: Icons.work,
      color: const Color(0xFF4CAF50),
    ),
    Category(
      name: 'Freelance',
      icon: Icons.computer,
      color: const Color(0xFF2196F3),
    ),
    Category(
      name: 'Investment',
      icon: Icons.trending_up,
      color: const Color(0xFF9C27B0),
    ),
    Category(
      name: 'Bonus',
      icon: Icons.card_giftcard,
      color: const Color(0xFFFF9800),
    ),
    Category(
      name: 'Other',
      icon: Icons.monetization_on,
      color: const Color(0xFF00BCD4),
    ),
  ];

  static final List<Category> expenseCategories = [
    Category(
      name: 'Food',
      icon: Icons.restaurant,
      color: const Color(0xFFE91E63),
    ),
    Category(
      name: 'Travel',
      icon: Icons.directions_car,
      color: const Color(0xFF009688),
    ),
    Category(
      name: 'Bills',
      icon: Icons.receipt,
      color: const Color(0xFF673AB7),
    ),
    Category(
      name: 'Entertainment',
      icon: Icons.movie,
      color: const Color(0xFFFF5722),
    ),
    Category(
      name: 'Shopping',
      icon: Icons.shopping_bag,
      color: const Color(0xFFFFC107),
    ),
    Category(
      name: 'Health',
      icon: Icons.local_hospital,
      color: const Color(0xFF4CAF50),
    ),
    Category(
      name: 'Education',
      icon: Icons.school,
      color: const Color(0xFF3F51B5),
    ),
    Category(
      name: 'Other',
      icon: Icons.category,
      color: const Color(0xFF757575),
    ),
  ];

  static Category getCategoryByName(String name, bool isIncome) {
    final categories = isIncome ? incomeCategories : expenseCategories;
    try {
      return categories.firstWhere((cat) => cat.name == name);
    } catch (e) {
      return categories.last;
    }
  }
}
