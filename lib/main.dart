import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import 'models/expense.dart';
import 'screens/add_expense_screen.dart';
import 'screens/all_expense_screen.dart';
import 'screens/budget_screen.dart';
import 'screens/home_screen.dart';
import 'services/storage_service.dart';
import 'services/update_service.dart';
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

  bool _isLoading = true;
  bool _hasCheckedForUpdate = false;

  @override
  void initState() {
    super.initState();
    _loadSavedData();
  }

  // Load previously saved information
  Future<void> _loadSavedData() async {
    final savedExpenses = await StorageService.loadExpenses();
    final savedBudget = await StorageService.loadBudget();
    final savedPeriod = await StorageService.loadBudgetPeriod();

    if (!mounted) return;

    setState(() {
      _expenses.addAll(savedExpenses);
      _budget = savedBudget;
      _budgetPeriod = savedPeriod;
      _isLoading = false;
    });

    _checkForUpdates();
  }

  // Check for a newer app version
  Future<void> _checkForUpdates() async {
    if (_hasCheckedForUpdate) return;

    _hasCheckedForUpdate = true;

    final update = await UpdateService.checkForUpdate();

    if (!mounted || update == null) return;

    _showUpdateDialog(update);
  }

  // Show update notification
  void _showUpdateDialog(Map<String, String> update) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('🎉 Update Available!'),
          content: Text(
            'A new version of Student Budget Tracker is available.\n\n'
            'Current version: ${update['currentVersion']}\n'
            'Latest version: ${update['latestVersion']}\n\n'
            'Update now to enjoy the latest improvements.',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text('Later'),
            ),
            ElevatedButton(
              onPressed: () async {
                final uri = Uri.parse(update['downloadUrl']!);

                final launched = await launchUrl(
                  uri,
                  mode: LaunchMode.externalApplication,
                );

                if (dialogContext.mounted) {
                  Navigator.pop(dialogContext);
                }

                if (!launched && mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Could not open the download page.'),
                    ),
                  );
                }
              },
              child: const Text('Download Update'),
            ),
          ],
        );
      },
    );
  }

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

      await StorageService.saveExpenses(_expenses);

      if (!mounted) return;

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

            StorageService.saveBudget(amount);
            StorageService.saveBudgetPeriod(period);
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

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