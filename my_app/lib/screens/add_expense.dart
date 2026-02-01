import 'package:flutter/material.dart';
import 'package:my_app/models/expense_model.dart';

class AddExpense extends StatefulWidget {
  const AddExpense({super.key});

  @override
  State<AddExpense> createState() => _AddExpenseState();
}

class _AddExpenseState extends State<AddExpense> {
  final _titleController = TextEditingController();
  final _amountController = TextEditingController();
  DateTime? _selectedDate;
  final _formKey = GlobalKey<FormState>();

  Future<void> _showDatePicker() async {
    final DatePick = await showDatePicker(
      context: context,
      firstDate: DateTime(2025),
      lastDate: DateTime.now(),
    );
    if (DatePick != null) {
      setState(() {
        _selectedDate = DatePick;
      });
    }
  }

  void add() {
    if ((_formKey.currentState?.validate() ?? false) && _selectedDate != null) {
      final title = _titleController.text;
      final amount = double.parse(_amountController.text);
      print("title:$title,amount: $amount");
      //final newExpense = {
        //"title": title,
        //"amount": amount,
        //"date": _selectedDate,
     // };
      final newExpense=ExpenseModel(title: title,
        amount: amount,
        date: _selectedDate);

      Navigator.pop(context, newExpense);
    }
  }

  void resetForm() {
    _formKey.currentState?.reset();
    _titleController.clear();
    _amountController.clear();
    setState(() {
      _selectedDate = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Add Expense")),
      body: Form(
        key: _formKey,
        child: Column(
          children: [
            TextFormField(
              controller: _titleController,
              decoration: InputDecoration(labelText: "Title"),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Title Required";
                }
              },
            ),
            TextFormField(
              controller: _amountController,
              decoration: InputDecoration(labelText: "Amount"),
              validator: (value) {
                if (value == null || double.tryParse(value) == null) {
                  return "Enter a Number";
                }
              },
            ),
            Text(
              _selectedDate == null
                  ? "No Date Chosen"
                  : "picked date ${_selectedDate!.day}",
            ),
            TextButton(
              onPressed: () => _showDatePicker(),
              child: Text("select Date"),
            ),
            TextButton(onPressed: () => add(), child: Text("Add Expense")),

            ElevatedButton(
              child: Text("Reset"),
              onPressed: () => resetForm(),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepOrange,
                foregroundColor: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
