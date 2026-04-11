import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../bloc/expense_bloc.dart';
import '../bloc/expense_event.dart';
import '../bloc/expense_state.dart';
import '../model/expense_category.dart';
import '../widgets/add_expense_sheet.dart';

class ExpenseListScreen extends StatelessWidget {
  const ExpenseListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          BlocSelector<ExpenseBloc, ExpenseState, ExpenseCategory>(
            selector: (state) => (state as ExpenseStateSuccess).filter,
            builder: (context, filter) => PopupMenuButton<ExpenseCategory>(
              icon: Icon(Icons.filter_list),
              onSelected: (value) => context.read<ExpenseBloc>().add(UpdateExpenseFilterEvent(value)),
              itemBuilder: (_) =>
                  ExpenseCategory.values.map((c) => PopupMenuItem(value: c, child: Text(c.name))).toList(),
            ),
          ),
        ],
      ),
      body: BlocBuilder<ExpenseBloc, ExpenseState>(
        builder: (BuildContext context, ExpenseState state) {
          final successState = state as ExpenseStateSuccess;

          return Padding(
            padding: EdgeInsetsGeometry.all(20),
            child: SingleChildScrollView(
              child: DataTable(
                columnSpacing: 20,
                horizontalMargin: 15,
                columns: const <DataColumn>[
                  DataColumn(label: Text('Description')),
                  DataColumn(label: Text('Amount')),
                  DataColumn(label: Text('Date')),
                  DataColumn(label: Text('Delete?')),
                ],
                rows: successState.filteredExpenses
                    .map(
                      (expense) => DataRow(
                        cells: [
                          DataCell(
                            Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(expense.description),
                                Text(expense.expenseCategory.name, style: TextStyle(fontSize: 12, color: Colors.grey)),
                              ],
                            ),
                          ),
                          DataCell(Text('${expense.amount.toString()} €')),
                          DataCell(Text(DateFormat('dd.MM.yyyy').format(expense.date))),
                          DataCell(
                            IconButton(
                              onPressed: () {
                                context.read<ExpenseBloc>().add(DeleteExpenseEvent(expense.id));
                              },
                              icon: Icon(Icons.delete),
                            ),
                          ),
                        ],
                      ),
                    )
                    .toList(),
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () {
          showModalBottomSheet(context: context, isScrollControlled: true, builder: (_) => AddExpenseSheet());
        },
      ),
    );
  }
}
