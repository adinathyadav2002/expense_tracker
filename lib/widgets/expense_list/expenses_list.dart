// why is this file needed?
// ans: This file is needed to create a widget that displays a list of expenses.
import 'package:expense_tracker/main.dart';
// why import 'package:expense_tracker/models/expense.dart';
// ans: to use the Expense model in this file
import 'package:expense_tracker/models/expense.dart';
import 'package:expense_tracker/widgets/expense_list/expenses_item.dart';
import 'package:flutter/material.dart';

class ExpensesList extends StatelessWidget {
  const ExpensesList({
    super.key,
    required this.expenses,
    required this.onRemoveExpense,
  });

  final List<Expense> expenses;
  final Function(Expense expense) onRemoveExpense;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: expenses.length,
      itemBuilder: (ctx, index) {
        return Dismissible(
          key: ValueKey(expenses[index]),
          background: Container(color: kColorScheme.error),
          onDismissed: (direction) {
            onRemoveExpense(expenses[index]);
          },
          child: ExpensesItem(expense: expenses[index]),
        );
      },
    );
  }
}
