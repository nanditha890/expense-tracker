import 'package:expense_tracker/models/expense.dart';
import 'package:expense_tracker/widgets/expenses_list/expense_item.dart';
import 'package:flutter/material.dart';

class ExpensesList extends StatelessWidget {
  const ExpensesList({required this.expense, required this.onRemoveExpenses});
  final List<Expense> expense;
  final void Function(Expense expense) onRemoveExpenses;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.builder(
        itemCount: expense.length,
        itemBuilder: (context, index) {
          return Dismissible(
            onDismissed: (direction) {
              onRemoveExpenses(expense[index]);
            },
            key: ValueKey(expense[index]),
            background: Container(
              color: Theme.of(context).colorScheme.error,
              margin: EdgeInsets.symmetric(
                horizontal: Theme.of(context).cardTheme.margin!.horizontal,
              ),
            ),

            child: ExpenseItem(expenses: expense[index]),
          );
        },
      ),
    );
  }
}
