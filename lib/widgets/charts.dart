import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../models/export.dart';

class ExpensePieChart extends StatelessWidget {
  final Map<String, double> expenses;

  const ExpensePieChart({
    super.key,
    required this.expenses,
  });

  @override
  Widget build(BuildContext context) {
    if (expenses.isEmpty) {
      return Center(
        child: Text(
          'No expense data',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      );
    }

    final total = expenses.values.fold<double>(0, (a, b) => a + b);
    final sections = <PieChartSectionData>[];

    expenses.forEach((category, amount) {
      final categoryObj = Category.getCategoryByName(category, false);
      sections.add(
        PieChartSectionData(
          value: amount,
          title: '${(amount / total * 100).toStringAsFixed(0)}%',
          radius: 50,
          color: categoryObj.color,
          titleStyle: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      );
    });

    return PieChart(
      PieChartData(
        sections: sections,
        centerSpaceRadius: 40,
        sectionsSpace: 2,
      ),
    );
  }
}

class IncomeExpenseBarChart extends StatelessWidget {
  final Map<String, double> dailyData;

  const IncomeExpenseBarChart({
    super.key,
    required this.dailyData,
  });

  @override
  Widget build(BuildContext context) {
    if (dailyData.isEmpty) {
      return Center(
        child: Text(
          'No data available',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      );
    }

    final maxY = dailyData.values.fold<double>(0, (a, b) => a > b ? a : b);

    return BarChart(
      BarChartData(
        maxY: maxY,
        barGroups: List.generate(
          dailyData.length,
          (index) {
            final key = dailyData.keys.toList()[index];
            return BarChartGroupData(
              x: index,
              barRods: [
                BarChartRodData(
                  toY: dailyData[key]!,
                  color: const Color(0xFF6366F1),
                  width: 16,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(4),
                    topRight: Radius.circular(4),
                  ),
                ),
              ],
            );
          },
        ),
        titlesData: FlTitlesData(
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (value, meta) {
                final key = dailyData.keys.toList()[value.toInt()];
                return Text(
                  key,
                  style: const TextStyle(fontSize: 10),
                );
              },
            ),
          ),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (value, meta) {
                return Text(
                  '\$${value.toInt()}',
                  style: const TextStyle(fontSize: 10),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
