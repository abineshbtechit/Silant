import 'package:flutter/material.dart';
import 'package:my_app/models/expense_model.dart';

class ExpenseHome extends StatefulWidget {
  ExpenseHome({super.key});

  @override
  State<ExpenseHome> createState() => _ExpenseHomeState();
}

class _ExpenseHomeState extends State<ExpenseHome> {
  List<ExpenseModel> expense = [
    ExpenseModel(amount: 30, title: "grocery", date: DateTime.now()),
    ExpenseModel(amount: 30, title: "grocery", date: DateTime.now()),
  ];
  final double total_budget = 5000;
  double get total_expense =>
      expense.fold(0.0, (sum, item) => sum + item.amount);

  double get total_balance => total_budget - total_expense;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final newExpense =
              await Navigator.pushNamed(context, '/add-expense')
                  as ExpenseModel;
          setState(() {
            expense.add(newExpense);
          });
        },
        child: Icon(Icons.add),
      ),
      appBar: AppBar(title: Text("Expence Trackerr")),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(10.0),
            child: Column(
              
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Total Budject:${total_budget}",
                  style: TextStyle(background: Paint()..color = Colors.amber),
                ),
                Text(
                  "Total Expenses:${total_expense}",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: expense.length,
              itemBuilder: (context, index) {
                final expen = expense[index];
                return ExpenseCard(
                  title: expen.title,
                  amount: expen.amount,
                  date: expen.date.toString(),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class ExpenseCard extends StatelessWidget {
  final String title;
  final String date;
  final double amount;
  const ExpenseCard({
    required this.title,
    required this.date,
    required this.amount,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(10),
      elevation: 7,
      child: Padding(
        padding: EdgeInsets.all(78),

        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(title, style: TextStyle(fontSize: 30)),
                Text(date),
              ],
            ),
            Container(
              child: Text(" ${amount.toString()}"),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.deepOrange),
                borderRadius: BorderRadius.circular(5.0),
              ),
              padding: EdgeInsets.all(10.0),
            ),
          ],
        ),
      ),
    );
  }
}
