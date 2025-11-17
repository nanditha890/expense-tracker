import 'package:expense_tracker/models/expense.dart';
import 'package:expense_tracker/widgets/charts.dart';
import 'package:expense_tracker/widgets/expenses_list/expenses_list.dart';
import 'package:expense_tracker/widgets/expenses_list/new_expense.dart';
import 'package:flutter/material.dart';

class ExpenseScreen extends StatefulWidget {
  const ExpenseScreen({super.key});

  @override
  State<ExpenseScreen> createState() => _ExpenseScreenState();
}

class _ExpenseScreenState extends State<ExpenseScreen> {
  final List<Expense> registeredExpenses = [
    Expense(
      title: "flutter",
      amount: 20000,
      calendar: DateTime.now(),
      categories: Category.work,
    ),
    Expense(
      title: "chat",
      amount: 2000,
      calendar: DateTime.now(),
      categories: Category.food,
    ),
    Expense(
      title: "movie",
      amount: 3000,
      calendar: DateTime.now(),
      categories: Category.leisure,
    ),
  ];
  void openAddExpenseOverlay() {
    showModalBottomSheet(
      isScrollControlled: true,
      context: context,
      builder: (BuildContext) => NewExpense(onAddExpense: _addExpense),
    );
  }

  void _addExpense(Expense expense) {
    setState(() {
      registeredExpenses.add(expense);
    });
  }

  void _removeExpense(Expense expense) {
    final expenseIndex = registeredExpenses.indexOf(expense);
    setState(() {
      registeredExpenses.remove(expense);
    });
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("expense deleted"),
        action: SnackBarAction(
          label: "undo",
          onPressed: () {
            setState(() {
              registeredExpenses.insert(expenseIndex, expense);
            });
          },
        ),
        duration: Duration(seconds: 3),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    Widget mainContent = Center(
      child: Text("no expenses found try adding one "),
    );
    if (registeredExpenses.isNotEmpty) {
      mainContent = ExpensesList(
        expense: registeredExpenses,
        onRemoveExpenses: _removeExpense,
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text("Flutter Expense Tracker"),
        actions: [
          IconButton(onPressed: openAddExpenseOverlay, icon: Icon(Icons.add)),
        ],
      ),
      body: Column(
        children: [Charts(expenses: registeredExpenses), mainContent],
      ),
    );
  }
}
