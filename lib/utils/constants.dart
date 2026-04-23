import 'package:intl/intl.dart';

class AppConstants {
  // Formatting
  static final NumberFormat currencyFormatter = NumberFormat.currency(
    symbol: '\$',
    decimalDigits: 2,
  );

  static final DateFormat dateFormatter = DateFormat('MMM d, yyyy');
  static final DateFormat timeFormatter = DateFormat('hh:mm a');
  static final DateFormat monthYearFormatter = DateFormat('MMMM yyyy');

  // Padding & Spacing
  static const double paddingSmall = 8.0;
  static const double paddingMedium = 16.0;
  static const double paddingLarge = 24.0;

  // Border Radius
  static const double borderRadiusSmall = 8.0;
  static const double borderRadiusMedium = 12.0;
  static const double borderRadiusLarge = 16.0;

  // Messages
  static const String appName = 'MoneyMate';
  static const String noTransactions = 'No transactions yet';
  static const String noBudgets = 'No budgets set';
  static const String deleteWarning = 'Are you sure you want to delete this?';
  static const String budgetExceeded = 'Budget limit exceeded!';
}

class ValidationMessages {
  static const String required = 'This field is required';
  static const String invalidAmount = 'Please enter a valid amount';
  static const String amountMustBePositive = 'Amount must be greater than 0';
  static const String selectCategory = 'Please select a category';
  static const String selectDate = 'Please select a date';
}
