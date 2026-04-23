import 'package:hive_flutter/hive_flutter.dart';

part 'transaction.g.dart';

enum TransactionType { income, expense }

@HiveType(typeId: 0)
class Transaction extends HiveObject {
  @HiveField(0)
  late String id;

  @HiveField(1)
  late String title;

  @HiveField(2)
  late double amount;

  @HiveField(3)
  late TransactionType type;

  @HiveField(4)
  late String category;

  @HiveField(5)
  late DateTime dateTime;

  @HiveField(6)
  late String? description;

  Transaction({
    required this.id,
    required this.title,
    required this.amount,
    required this.type,
    required this.category,
    required this.dateTime,
    this.description,
  });

  factory Transaction.fromJson(Map<String, dynamic> json) {
    return Transaction(
      id: json['id'] as String,
      title: json['title'] as String,
      amount: (json['amount'] as num).toDouble(),
      type: json['type'] == 'income' ? TransactionType.income : TransactionType.expense,
      category: json['category'] as String,
      dateTime: DateTime.parse(json['dateTime'] as String),
      description: json['description'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'amount': amount,
    'type': type == TransactionType.income ? 'income' : 'expense',
    'category': category,
    'dateTime': dateTime.toIso8601String(),
    'description': description,
  };
}
