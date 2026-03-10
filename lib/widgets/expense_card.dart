import 'package:flutter/material.dart';
import '../models/expense.dart';
import '../models/category.dart';
import 'package:intl/intl.dart';

class ExpenseCard extends StatelessWidget {
  final Expense expense;
  final VoidCallback onTap;

  const ExpenseCard({super.key, required this.expense, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final categoryIcon = ExpenseCategory.categoryIcons[expense.category] ?? Icons.category;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: ListTile(
        onTap: onTap,
        leading: CircleAvatar(
          backgroundColor: Colors.blue[100],
          child: Icon(categoryIcon, color: Colors.blue[800]),
        ),
        title: Text(expense.title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text('${DateFormat('MMM dd, yyyy').format(expense.date)} • ${expense.category}'),
        trailing: Text(
          'GHS ${expense.amount.toStringAsFixed(2)}',
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.green),
        ),
      ),
    );
  }
}