import 'package:demo/features/expenses/model/expense_category.dart';

import '../model/expense.dart';

sealed class ExpenseState {}

class ExpenseStateLoading extends ExpenseState {}

class ExpenseStateSuccess extends ExpenseState {
  final List<Expense> allExpenses;
  final List<Expense> filteredExpenses;
  final ExpenseCategory filter;

  ExpenseStateSuccess({required this.allExpenses, required this.filter})
    : filteredExpenses = filter == ExpenseCategory.none
          ? allExpenses
          : allExpenses.where((e) => e.expenseCategory == filter).toList();

  ExpenseStateSuccess copyWith({List<Expense>? allExpenses, ExpenseCategory? filter}) {
    return ExpenseStateSuccess(allExpenses: allExpenses ?? this.allExpenses, filter: filter ?? this.filter);
  }
}

class ExpenseStateError extends ExpenseState {}
