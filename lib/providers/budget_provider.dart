import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../models/export.dart';
import '../database/hive_database.dart';

class BudgetProvider with ChangeNotifier {
  List<Budget> _budgets = [];
  String _currentMonth = '';

  List<Budget> get budgets => _budgets;

  List<Budget> get currentMonthBudgets {
    return _budgets.where((b) => b.month == _currentMonth).toList();
  }

  BudgetProvider() {
    _currentMonth = _getCurrentMonth();
    _loadBudgets();
  }

  String _getCurrentMonth() {
    final now = DateTime.now();
    return '${now.year}-${now.month.toString().padLeft(2, '0')}';
  }

  Future<void> _loadBudgets() async {
    _budgets = HiveDatabase.getAllBudgets();
    notifyListeners();
  }

  Future<void> addBudget({
    required String category,
    required double limit,
  }) async {
    const uuid = Uuid();
    final budget = Budget(
      id: uuid.v4(),
      category: category,
      limit: limit,
      month: _currentMonth,
      spent: 0.0,
    );

    await HiveDatabase.addBudget(budget);
    _budgets.add(budget);
    notifyListeners();
  }

  Future<void> updateBudget({
    required String id,
    required double limit,
  }) async {
    final index = _budgets.indexWhere((b) => b.id == id);
    if (index != -1) {
      _budgets[index].limit = limit;
      await HiveDatabase.updateBudget(_budgets[index]);
      notifyListeners();
    }
  }

  Future<void> deleteBudget(String id) async {
    await HiveDatabase.deleteBudget(id);
    _budgets.removeWhere((b) => b.id == id);
    notifyListeners();
  }

  Future<void> updateBudgetSpent(String categoryName, double amount) async {
    final budget = _budgets.firstWhere(
      (b) => b.category == categoryName && b.month == _currentMonth,
      orElse: () => Budget(
        id: const Uuid().v4(),
        category: categoryName,
        limit: 0,
        month: _currentMonth,
        spent: 0,
      ),
    );

    budget.spent = amount;
    await HiveDatabase.updateBudget(budget);
    
    final index = _budgets.indexWhere((b) => b.id == budget.id);
    if (index != -1) {
      _budgets[index] = budget;
    } else {
      _budgets.add(budget);
    }
    
    notifyListeners();
  }

  List<Budget> getExceededBudgets() {
    return _budgets.where((b) => b.isExceeded()).toList();
  }

  Budget? getBudgetForCategory(String category) {
    try {
      return _budgets.firstWhere(
        (b) => b.category == category && b.month == _currentMonth,
      );
    } catch (e) {
      return null;
    }
  }

  Future<void> refreshBudgets() async {
    _currentMonth = _getCurrentMonth();
    await _loadBudgets();
  }
}
