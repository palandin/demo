import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../bloc/expense_bloc.dart';
import '../bloc/expense_event.dart';
import '../model/expense.dart';
import '../model/expense_category.dart';

class AddExpenseSheet extends StatefulWidget {
  const AddExpenseSheet({super.key});

  @override
  State<AddExpenseSheet> createState() => _AddExpenseSheetState();
}

class _AddExpenseSheetState extends State<AddExpenseSheet> {
  final _descriptionController = TextEditingController();
  final _amountController = TextEditingController();
  ExpenseCategory _selectedCategory = ExpenseCategory.none;
  DateTime _selectedDate = DateTime.now();

  @override
  void dispose() {
    _descriptionController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(20, 20, 20, MediaQuery.of(context).viewInsets.bottom),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20), 'Add new expense:'),
          Row(
            children: [
              SizedBox(width: 100, child: Text('Description:')),
              Expanded(child: TextField(controller: _descriptionController)),
            ],
          ),
          Row(
            children: [
              SizedBox(width: 100, child: Text('Amount:')),
              Expanded(child: TextField(controller: _amountController)),
            ],
          ),
          Row(
            children: [
              SizedBox(width: 100, child: Text('Date:')),
              TextButton(
                onPressed: () async {
                  final picked = await showDatePicker(
                    context: context,
                    initialDate: _selectedDate,
                    firstDate: DateTime(2020),
                    lastDate: DateTime.now(),
                  );
                  if (picked != null) setState(() => _selectedDate = picked);
                },
                child: Text(DateFormat('dd.MM.yyyy').format(_selectedDate)),
              ),
            ],
          ),
          Row(
            children: [
              SizedBox(width: 100, child: Text('Category:')),
              Expanded(
                child: DropdownButtonFormField<ExpenseCategory>(
                  initialValue: ExpenseCategory.none,
                  items: ExpenseCategory.values
                      .map((category) => DropdownMenuItem(value: category, child: Text(category.name)))
                      .toList(),
                  onChanged: (value) {
                    setState(() {
                      _selectedCategory = value!;
                    });
                  },
                ),
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: EdgeInsetsGeometry.fromLTRB(0, 20, 0, 20),
                child: ElevatedButton(
                  child: Text('Save'),
                  onPressed: () {
                    context.read<ExpenseBloc>().add(
                      AddExpenseEvent(
                        Expense(
                          amount: double.tryParse(_amountController.text) ?? 0.0,
                          date: _selectedDate,
                          description: _descriptionController.text,
                          expenseCategory: _selectedCategory,
                        ),
                      ),
                    );
                    Navigator.pop(context);
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
