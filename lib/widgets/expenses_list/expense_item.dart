import 'package:expense_tracker/models/expense.dart';
import 'package:flutter/material.dart';

class ExpenseItem extends StatelessWidget {
  const ExpenseItem({super.key, required this.expenses});
  final Expense expenses;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(expenses.title, style: Theme.of(context).textTheme.titleLarge),
            SizedBox(height: 6),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("\$ ${expenses.amount.toStringAsFixed(2)}"),
                Row(
                  children: [
                    Icon(categoryIcon[expenses.categories]),
                    SizedBox(width: 8),
                    Text("${expenses.formatedDate}"),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
