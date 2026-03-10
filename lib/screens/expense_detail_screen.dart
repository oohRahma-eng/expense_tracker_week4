import 'package:flutter/material.dart';
import '../models/expense.dart';
import '../database/expense_database.dart';
import 'add_expense_screen.dart';
import 'package:intl/intl.dart';

class ExpenseDetailScreen extends StatelessWidget {
  final Expense expense;
  const ExpenseDetailScreen({super.key, required this.expense});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Details'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () async {
              final result = await Navigator.push(context, MaterialPageRoute(builder: (context) => AddExpenseScreen(expense: expense)));
              // ignore: use_build_context_synchronously
              if (result == true) Navigator.pop(context, true);
            },
          ),
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () async {
              await ExpenseDatabase.instance.deleteExpense(expense.id!);
              // ignore: use_build_context_synchronously
              Navigator.pop(context, true);
            },
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(expense.title, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            Text('GHS ${expense.amount.toStringAsFixed(2)}', style: const TextStyle(fontSize: 32, color: Colors.green)),
            const SizedBox(height: 10),
            Text('Category: ${expense.category}'),
            Text('Date: ${DateFormat('MMMM dd, yyyy').format(expense.date)}'),
            if (expense.notes != null) Text('Notes: ${expense.notes}'),
          ],
        ),
      ),
    );
  }
}