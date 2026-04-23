import 'package:hive_flutter/hive_flutter.dart';

part 'budget.g.dart';

@HiveType(typeId: 1)
class Budget extends HiveObject {
  @HiveField(0)
  late String id;

  @HiveField(1)
  late String category;

  @HiveField(2)
  late double limit;

  @HiveField(3)
  late String month; // Format: 'YYYY-MM'

  @HiveField(4)
  late double spent;

  Budget({
    required this.id,
    required this.category,
    required this.limit,
    required this.month,
    this.spent = 0.0,
  });

  bool isExceeded() => spent > limit;

  double getPercentage() => (spent / limit * 100).clamp(0, 100);

  double getRemainingAmount() => (limit - spent).clamp(0, double.infinity);
}
