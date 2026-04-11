import 'package:demo/features/expenses/bloc/expense_event.dart';
import 'package:demo/features/expenses/bloc/expense_state.dart';
import 'package:demo/features/expenses/model/expense_category.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../model/expense.dart';

class ExpenseBloc extends Bloc<ExpenseEvent, ExpenseState> {
  ExpenseBloc() : super(ExpenseStateSuccess(allExpenses: ExpenseBloc.getMockList(), filter: ExpenseCategory.none)) {
    on<AddExpenseEvent>((event, emit) {
      final successState = state as ExpenseStateSuccess;
      final oldList = successState.allExpenses;
      final newList = <Expense>[...oldList, event.expense];

      emit(successState.copyWith(allExpenses: newList));
    });

    on<DeleteExpenseEvent>((event, emit) {
      final successState = state as ExpenseStateSuccess;
      final oldList = successState.allExpenses;
      final newList = oldList.where((e) => e.id != event.expenseId).toList();

      emit(successState.copyWith(allExpenses: newList));
    });

    on<UpdateExpenseFilterEvent>((event, emit) {
      final successState = state as ExpenseStateSuccess;
      emit(successState.copyWith(filter: event.newFilter));
    });
  }

  static List<Expense> getMockList() {
    return <Expense>[
      Expense(description: 'Cheese', amount: 3.44, date: DateTime.now(), expenseCategory: ExpenseCategory.food),
      Expense(description: 'Shirt', amount: 78.44, date: DateTime.now(), expenseCategory: ExpenseCategory.clothes),
      Expense(
        description: 'Netflix',
        amount: 13.44,
        date: DateTime.now(),
        expenseCategory: ExpenseCategory.entertainment,
      ),
    ];
  }
}
