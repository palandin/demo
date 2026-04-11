import 'package:bloc_test/bloc_test.dart';
import 'package:demo/features/expenses/bloc/expense_bloc.dart';
import 'package:demo/features/expenses/bloc/expense_event.dart';
import 'package:demo/features/expenses/bloc/expense_state.dart';
import 'package:demo/features/expenses/model/expense.dart';
import 'package:demo/features/expenses/model/expense_category.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ExpenseBloc', () {
    final testExpense = Expense(amount: 5.0, date: DateTime.now());

    blocTest<ExpenseBloc, ExpenseState>(
      'adds expense to list',
      build: () => ExpenseBloc(),
      seed: () => ExpenseStateSuccess(allExpenses: [], filter: ExpenseCategory.none),
      act: (bloc) => bloc.add(AddExpenseEvent(testExpense)),
      expect: () => [isA<ExpenseStateSuccess>().having((s) => s.allExpenses.length, 'length', 1)],
    );

    blocTest<ExpenseBloc, ExpenseState>(
      'removes expense from list',
      build: () => ExpenseBloc(),
      seed: () => ExpenseStateSuccess(allExpenses: [testExpense], filter: ExpenseCategory.none),
      act: (bloc) => bloc.add(DeleteExpenseEvent(testExpense.id)),
      expect: () => [isA<ExpenseStateSuccess>().having((s) => s.allExpenses.length, 'length', 0)],
    );

    blocTest<ExpenseBloc, ExpenseState>(
      'updates filter',
      build: () => ExpenseBloc(),
      act: (bloc) => bloc.add(UpdateExpenseFilterEvent(ExpenseCategory.food)),
      expect: () => [isA<ExpenseStateSuccess>().having((s) => s.filter, 'filter', ExpenseCategory.food)],
    );
  });
}
