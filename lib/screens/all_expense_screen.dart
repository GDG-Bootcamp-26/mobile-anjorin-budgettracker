import 'package:flutter/material.dart';

import '../models/expense.dart';
import '../utils/app_theme.dart';
import '../widgets/expense_tile.dart';

class AllExpensesScreen extends StatelessWidget {
  final List<Expense> expenses;

  const AllExpensesScreen({
    super.key,
    required this.expenses,
  });

  @override
  Widget build(BuildContext context) {
    final sortedExpenses = List<Expense>.from(expenses)
      ..sort((a, b) => b.date.compareTo(a.date));

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'All expenses',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SafeArea(
        child: sortedExpenses.isEmpty
            ? Center(
                child: Padding(
                  padding: const EdgeInsets.all(30),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.receipt_long_outlined,
                        size: 65,
                        color: AppTheme.textSecondary,
                      ),
                      const SizedBox(height: 18),
                      const Text(
                        'No expenses yet',
                        style: TextStyle(
                          color: AppTheme.textPrimary,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Your recorded expenses will appear here.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: AppTheme.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              )
            : ListView.builder(
                padding: const EdgeInsets.all(20),
                itemCount: sortedExpenses.length,
                itemBuilder: (context, index) {
                  return ExpenseTile(
                    expense: sortedExpenses[index],
                  );
                },
              ),
      ),
    );
  }
}