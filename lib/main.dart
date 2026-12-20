import 'package:flutter/material.dart';

import 'models/expense.dart';
import 'screens/add_expense_screen.dart';
import 'screens/all_expense_screen.dart';
import 'screens/budget_screen.dart';
import 'screens/home_screen.dart';
import 'utils/app_theme.dart';

void main() {
  runApp(const StudentBudgetTrackerApp());
}

class StudentBudgetTrackerApp extends StatelessWidget {
  const StudentBudgetTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Student Budget Tracker',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: const BudgetTrackerRoot(),
    );
  }
}

class BudgetTrackerRoot extends StatefulWidget {
  const BudgetTrackerRoot({super.key});

  @override
  State<BudgetTrackerRoot> createState() =>
      _BudgetTrackerRootState();
}

class _BudgetTrackerRootState extends State<BudgetTrackerRoot> {
  double _budget = 50000;

  BudgetPeriod _budgetPeriod = BudgetPeriod.monthly;

  final List<Expense> _expenses = [];

  Future<void> _openAddExpense() async {
    final expense = await Navigator.push<Expense>(
      context,
      MaterialPageRoute(
        builder: (context) => const AddExpenseScreen(),
      ),
    );

    if (!mounted) return;

    if (expense != null) {
      setState(() {
        _expenses.add(expense);
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Expense recorded successfully!'),
        ),
      );
    }
  }

  Future<void> _openAllExpenses() async {
    await Navigator.push<void>(
      context,
      MaterialPageRoute(
        builder: (context) => AllExpensesScreen(
          expenses: List<Expense>.from(_expenses),
        ),
      ),
    );
  }

  Future<void> _openBudgetScreen() async {
    await Navigator.push<void>(
      context,
      MaterialPageRoute(
        builder: (context) => BudgetScreen(
          budget: _budget,
          period: _budgetPeriod,
          expenses: List<Expense>.from(_expenses),
          onSaveBudget: (amount, period) {
            setState(() {
              _budget = amount;
              _budgetPeriod = period;
            });
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return HomeScreen(
      expenses: _expenses,
      budget: _budget,
      period: _budgetPeriod,
      onAddExpense: _openAddExpense,
      onViewAllExpenses: _openAllExpenses,
      onManageBudget: _openBudgetScreen,
    );
  }
}