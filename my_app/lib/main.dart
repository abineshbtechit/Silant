import 'package:flutter/material.dart';
import 'package:my_app/screens/add_expense.dart';
import 'package:my_app/screens/home.dart';

void main() {
  runApp(const ExpenseApp());
}
class ExpenseApp extends StatelessWidget {
  const ExpenseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
    routes:{
         '/':(context)=>ExpenseHome(),
         '/add-expense':(context)=>AddExpense()
    }
    );
  }
}

