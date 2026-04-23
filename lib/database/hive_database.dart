import 'package:hive_flutter/hive_flutter.dart';
import '../models/export.dart';

class HiveDatabase {
  static const String transactionsBox = 'transactions';
  static const String budgetsBox = 'budgets';
  static const String settingsBox = 'settings';

  static Future<void> initializeHive() async {
    await Hive.initFlutter();

    // Register Hive adapters
    Hive.registerAdapter(TransactionAdapter());
    Hive.registerAdapter(TransactionTypeAdapter());
    Hive.registerAdapter(BudgetAdapter());

    // Open boxes
    await Hive.openBox<Transaction>(transactionsBox);
    await Hive.openBox<Budget>(budgetsBox);
    await Hive.openBox(settingsBox);
  }

  // Transaction operations
  static Future<void> addTransaction(Transaction transaction) async {
    final box = Hive.box<Transaction>(transactionsBox);
    await box.put(transaction.id, transaction);
  }

  static Future<void> updateTransaction(Transaction transaction) async {
    final box = Hive.box<Transaction>(transactionsBox);
    await box.put(transaction.id, transaction);
  }

  static Future<void> deleteTransaction(String id) async {
    final box = Hive.box<Transaction>(transactionsBox);
    await box.delete(id);
  }

  static List<Transaction> getAllTransactions() {
    final box = Hive.box<Transaction>(transactionsBox);
    return box.values.toList();
  }

  static List<Transaction> getTransactionsByMonth(int year, int month) {
    final box = Hive.box<Transaction>(transactionsBox);
    return box.values.where((transaction) {
      return transaction.dateTime.year == year && 
             transaction.dateTime.month == month;
    }).toList();
  }

  static List<Transaction> getTransactionsByCategory(String category) {
    final box = Hive.box<Transaction>(transactionsBox);
    return box.values.where((t) => t.category == category).toList();
  }

  static List<Transaction> getTransactionsByDateRange(DateTime startDate, DateTime endDate) {
    final box = Hive.box<Transaction>(transactionsBox);
    return box.values.where((transaction) {
      return transaction.dateTime.isAfter(startDate) && 
             transaction.dateTime.isBefore(endDate);
    }).toList();
  }

  static double getTotalIncome({DateTime? startDate, DateTime? endDate}) {
    final box = Hive.box<Transaction>(transactionsBox);
    double total = 0;
    
    for (var transaction in box.values) {
      if (transaction.type == TransactionType.income) {
        if (startDate != null && endDate != null) {
          if (transaction.dateTime.isAfter(startDate) && 
              transaction.dateTime.isBefore(endDate)) {
            total += transaction.amount;
          }
        } else {
          total += transaction.amount;
        }
      }
    }
    return total;
  }

  static double getTotalExpense({DateTime? startDate, DateTime? endDate}) {
    final box = Hive.box<Transaction>(transactionsBox);
    double total = 0;
    
    for (var transaction in box.values) {
      if (transaction.type == TransactionType.expense) {
        if (startDate != null && endDate != null) {
          if (transaction.dateTime.isAfter(startDate) && 
              transaction.dateTime.isBefore(endDate)) {
            total += transaction.amount;
          }
        } else {
          total += transaction.amount;
        }
      }
    }
    return total;
  }

  // Budget operations
  static Future<void> addBudget(Budget budget) async {
    final box = Hive.box<Budget>(budgetsBox);
    await box.put(budget.id, budget);
  }

  static Future<void> updateBudget(Budget budget) async {
    final box = Hive.box<Budget>(budgetsBox);
    await box.put(budget.id, budget);
  }

  static Future<void> deleteBudget(String id) async {
    final box = Hive.box<Budget>(budgetsBox);
    await box.delete(id);
  }

  static List<Budget> getAllBudgets() {
    final box = Hive.box<Budget>(budgetsBox);
    return box.values.toList();
  }

  static List<Budget> getBudgetsByMonth(String month) {
    final box = Hive.box<Budget>(budgetsBox);
    return box.values.where((budget) => budget.month == month).toList();
  }

  static Budget? getBudgetByCategory(String category, String month) {
    final box = Hive.box<Budget>(budgetsBox);
    try {
      return box.values.firstWhere(
        (budget) => budget.category == category && budget.month == month,
      );
    } catch (e) {
      return null;
    }
  }

  // Settings operations
  static Future<void> setThemeMode(String mode) async {
    final box = Hive.box(settingsBox);
    await box.put('themeMode', mode);
  }

  static String getThemeMode() {
    final box = Hive.box(settingsBox);
    return box.get('themeMode', defaultValue: 'system') as String;
  }

  static Future<void> clearAllData() async {
    await Hive.box<Transaction>(transactionsBox).clear();
    await Hive.box<Budget>(budgetsBox).clear();
    await Hive.box(settingsBox).clear();
  }
}
