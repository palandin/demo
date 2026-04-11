import 'package:uuid/uuid.dart';

import 'expense_category.dart';

class Expense {
  final String id = Uuid().v4();
  final String description;
  final double amount;
  final DateTime date;
  final ExpenseCategory expenseCategory;

  Expense({
    required this.amount,
    required this.date,
    this.description = '',
    this.expenseCategory = ExpenseCategory.none,
  });
}
