import 'package:demo/features/expenses/model/expense_category.dart';

import '../model/expense.dart';

sealed class ExpenseEvent {}

class AddExpenseEvent extends ExpenseEvent {
  final Expense expense;

  AddExpenseEvent(this.expense);
}

class DeleteExpenseEvent extends ExpenseEvent {
  final String expenseId;

  DeleteExpenseEvent(this.expenseId);
}

class UpdateExpenseFilterEvent extends ExpenseEvent {
  final ExpenseCategory newFilter;

  UpdateExpenseFilterEvent(this.newFilter);
}
