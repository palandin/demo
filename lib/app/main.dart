import 'package:demo/features/expenses/screens/expense_list_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../features/expenses/bloc/expense_bloc.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [BlocProvider(create: (_) => ExpenseBloc())],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Expenses',
        theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
        home: const ExpenseListScreen(),
      ),
    );
  }
}
