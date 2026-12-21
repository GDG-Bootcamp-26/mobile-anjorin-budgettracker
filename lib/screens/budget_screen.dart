import 'package:flutter/material.dart';

import '../models/expense.dart';
import '../utils/app_theme.dart';
import '../widgets/budget_progress.dart';

class BudgetScreen extends StatefulWidget {
  final double budget;
  final BudgetPeriod period;
  final List<Expense> expenses;

  final void Function(
    double amount,
    BudgetPeriod period,
  ) onSaveBudget;

  const BudgetScreen({
    super.key,
    required this.budget,
    required this.period,
    required this.expenses,
    required this.onSaveBudget,
  });

  @override
  State<BudgetScreen> createState() => _BudgetScreenState();
}

class _BudgetScreenState extends State<BudgetScreen> {
  late final TextEditingController _budgetController;

  late BudgetPeriod _selectedPeriod;

  @override
  void initState() {
    super.initState();

    _budgetController = TextEditingController(
      text: widget.budget.toStringAsFixed(0),
    );

    _selectedPeriod = widget.period;
  }

  @override
  void dispose() {
    _budgetController.dispose();
    super.dispose();
  }

  void _saveBudget() {
    final amount = double.tryParse(
      _budgetController.text.trim(),
    );

    if (amount == null ||
        !amount.isFinite ||
        amount <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Please enter a valid budget greater than zero.',
          ),
        ),
      );

      return;
    }

    widget.onSaveBudget(amount, _selectedPeriod);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Budget updated successfully!'),
      ),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final periodExpenses = filterExpensesForPeriod(
      widget.expenses,
      _selectedPeriod,
    );

    final totalSpent = calculateTotal(periodExpenses);

    final currentBudget = double.tryParse(
          _budgetController.text.trim(),
        ) ??
        widget.budget;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Manage budget',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(22),
          children: [
            const Text(
              'Take control of your money.',
              style: TextStyle(
                color: AppTheme.textPrimary,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Choose a budget and track your spending.',
              style: TextStyle(
                color: AppTheme.textSecondary,
              ),
            ),
            const SizedBox(height: 30),
            const Text(
              'BUDGET PERIOD',
              style: TextStyle(
                color: AppTheme.textSecondary,
                fontSize: 11,
                fontWeight: FontWeight.bold,
                letterSpacing: 1,
              ),
            ),
            const SizedBox(height: 10),
            DropdownButtonFormField<BudgetPeriod>(
              initialValue: _selectedPeriod,
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.calendar_month),
              ),
              dropdownColor: AppTheme.surface,
              items: BudgetPeriod.values.map((period) {
                return DropdownMenuItem<BudgetPeriod>(
                  value: period,
                  child: Text(period.label),
                );
              }).toList(),
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    _selectedPeriod = value;
                  });
                }
              },
            ),
            const SizedBox(height: 25),
            const Text(
              'BUDGET AMOUNT',
              style: TextStyle(
                color: AppTheme.textSecondary,
                fontSize: 11,
                fontWeight: FontWeight.bold,
                letterSpacing: 1,
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _budgetController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                prefixText: '₦ ',
                hintText: 'Enter your budget',
              ),
              onChanged: (_) {
                setState(() {});
              },
            ),
            const SizedBox(height: 28),
            BudgetProgress(
              spent: totalSpent,
              budget: currentBudget,
            ),
            const SizedBox(height: 25),
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: AppTheme.surface,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                children: [
                  _BudgetRow(
                    label: 'Total spent',
                    amount: formatAmount(totalSpent),
                  ),
                  const SizedBox(height: 15),
                  const Divider(
                    color: AppTheme.surfaceLight,
                  ),
                  const SizedBox(height: 15),
                  _BudgetRow(
                    label: 'Remaining budget',
                    amount: formatAmount(
                      currentBudget - totalSpent,
                    ),
                    amountColor: currentBudget < totalSpent
                        ? AppTheme.danger
                        : AppTheme.primary,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
            SizedBox(
              height: 55,
              child: ElevatedButton(
                onPressed: _saveBudget,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primary,
                  foregroundColor: AppTheme.background,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                child: const Text(
                  'Save budget',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BudgetRow extends StatelessWidget {
  final String label;
  final String amount;
  final Color? amountColor;

  const _BudgetRow({
    required this.label,
    required this.amount,
    this.amountColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            label,
            style: const TextStyle(
              color: AppTheme.textSecondary,
              fontSize: 13,
            ),
          ),
        ),
        Text(
          amount,
          style: TextStyle(
            color: amountColor ?? AppTheme.textPrimary,
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        ),
      ],
    );
  }
}