import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../models/export.dart';
import '../database/hive_database.dart';

class FinanceProvider with ChangeNotifier {
  List<Transaction> _transactions = [];
  DateTime _selectedMonth = DateTime.now();
  String _categoryFilter = '';
  TransactionType? _typeFilter;

  List<Transaction> get transactions => _getFilteredTransactions();
  
  List<Transaction> get allTransactions => _transactions;

  DateTime get selectedMonth => _selectedMonth;

  String get categoryFilter => _categoryFilter;

  TransactionType? get typeFilter => _typeFilter;

  double get totalIncome {
    double total = 0;
    for (var t in _transactions) {
      if (t.type == TransactionType.income) {
        if (t.dateTime.year == _selectedMonth.year && 
            t.dateTime.month == _selectedMonth.month) {
          total += t.amount;
        }
      }
    }
    return total;
  }

  double get totalExpense {
    double total = 0;
    for (var t in _transactions) {
      if (t.type == TransactionType.expense) {
        if (t.dateTime.year == _selectedMonth.year && 
            t.dateTime.month == _selectedMonth.month) {
          total += t.amount;
        }
      }
    }
    return total;
  }

  double get balance => totalIncome - totalExpense;

  FinanceProvider() {
    _loadTransactions();
  }

  Future<void> _loadTransactions() async {
    _transactions = HiveDatabase.getAllTransactions();
    _transactions.sort((a, b) => b.dateTime.compareTo(a.dateTime));
    notifyListeners();
  }

  List<Transaction> _getFilteredTransactions() {
    List<Transaction> filtered = _transactions.where((t) {
      final monthMatch = t.dateTime.year == _selectedMonth.year && 
                         t.dateTime.month == _selectedMonth.month;
      
      final categoryMatch = _categoryFilter.isEmpty || t.category == _categoryFilter;
      
      final typeMatch = _typeFilter == null || t.type == _typeFilter;

      return monthMatch && categoryMatch && typeMatch;
    }).toList();

    filtered.sort((a, b) => b.dateTime.compareTo(a.dateTime));
    return filtered;
  }

  Future<void> addTransaction({
    required String title,
    required double amount,
    required TransactionType type,
    required String category,
    required DateTime dateTime,
    String? description,
  }) async {
    const uuid = Uuid();
    final transaction = Transaction(
      id: uuid.v4(),
      title: title,
      amount: amount,
      type: type,
      category: category,
      dateTime: dateTime,
      description: description,
    );

    await HiveDatabase.addTransaction(transaction);
    _transactions.add(transaction);
    _transactions.sort((a, b) => b.dateTime.compareTo(a.dateTime));
    notifyListeners();
  }

  Future<void> updateTransaction({
    required String id,
    required String title,
    required double amount,
    required TransactionType type,
    required String category,
    required DateTime dateTime,
    String? description,
  }) async {
    final transaction = Transaction(
      id: id,
      title: title,
      amount: amount,
      type: type,
      category: category,
      dateTime: dateTime,
      description: description,
    );

    await HiveDatabase.updateTransaction(transaction);
    
    final index = _transactions.indexWhere((t) => t.id == id);
    if (index != -1) {
      _transactions[index] = transaction;
    }
    
    _transactions.sort((a, b) => b.dateTime.compareTo(a.dateTime));
    notifyListeners();
  }

  Future<void> deleteTransaction(String id) async {
    await HiveDatabase.deleteTransaction(id);
    _transactions.removeWhere((t) => t.id == id);
    notifyListeners();
  }

  void setSelectedMonth(DateTime month) {
    _selectedMonth = DateTime(month.year, month.month);
    notifyListeners();
  }

  void setCategoryFilter(String category) {
    _categoryFilter = category;
    notifyListeners();
  }

  void setTypeFilter(TransactionType? type) {
    _typeFilter = type;
    notifyListeners();
  }

  void clearFilters() {
    _categoryFilter = '';
    _typeFilter = null;
    notifyListeners();
  }

  Map<String, double> getExpensesByCategory() {
    Map<String, double> expenses = {};
    
    for (var t in _transactions) {
      if (t.type == TransactionType.expense &&
          t.dateTime.year == _selectedMonth.year && 
          t.dateTime.month == _selectedMonth.month) {
        expenses[t.category] = (expenses[t.category] ?? 0) + t.amount;
      }
    }
    
    return expenses;
  }

  Map<String, double> getIncomeByCategory() {
    Map<String, double> income = {};
    
    for (var t in _transactions) {
      if (t.type == TransactionType.income &&
          t.dateTime.year == _selectedMonth.year && 
          t.dateTime.month == _selectedMonth.month) {
        income[t.category] = (income[t.category] ?? 0) + t.amount;
      }
    }
    
    return income;
  }

  Future<void> refreshTransactions() async {
    await _loadTransactions();
  }
}
