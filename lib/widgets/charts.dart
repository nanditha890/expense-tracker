import 'package:expense_tracker/models/expense.dart';
import 'package:expense_tracker/widgets/charts_bar.dart';
import 'package:flutter/material.dart';

class Charts extends StatelessWidget {
  final List<Expense> expenses;
  const Charts({super.key, required this.expenses});

  List<ExpenseBucket> get buckets {
    return [
      ExpenseBucket.forCategory(expenses, Category.food),
      ExpenseBucket.forCategory(expenses, Category.leisure),
      ExpenseBucket.forCategory(expenses, Category.travel),
      ExpenseBucket.forCategory(expenses, Category.work),
    ].where((bucket) => bucket.totalExpenses > 0).toList();
  }

  double get maxTotalExpense {
    double maxTotalExpense = 0;
    for (final bucket in buckets) {
      if (bucket.totalExpenses > maxTotalExpense) {
        maxTotalExpense = bucket.totalExpenses;
      }
    }
    return maxTotalExpense;
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode =
        MediaQuery.of(context).platformBrightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsets.all(16),
      child: SizedBox(
        height: 180,
        child: Row(
          children:
              buckets.map((bucket) {
                final total = bucket.totalExpenses;
                final max = maxTotalExpense;
                final fill = max == 0 ? 0.0 : total / max;
                return Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      ChartsBar(fill: fill),
                      SizedBox(height: 8),
                      Icon(
                        categoryIcon[bucket.category],
                        color: isDarkMode ? Colors.white : Colors.black,
                      ),
                    ],
                  ),
                );
              }).toList(),
        ),
      ),
    );
  }
}
