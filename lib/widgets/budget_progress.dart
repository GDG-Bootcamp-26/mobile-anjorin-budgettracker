import 'package:flutter/material.dart';

import '../models/expense.dart';
import '../utils/app_theme.dart';

class BudgetProgress extends StatelessWidget {
  final double spent;
  final double budget;

  const BudgetProgress({
    super.key,
    required this.spent,
    required this.budget,
  });

  @override
  Widget build(BuildContext context) {
    final progress = budget > 0
        ? (spent / budget).clamp(0.0, 1.0).toDouble()
        : 0.0;

    final exceeded = spent > budget;
    final reached = spent >= budget;

    final progressColor = reached
        ? AppTheme.danger
        : AppTheme.primary;

    String message;

    if (budget <= 0) {
      message = 'Set a budget to start tracking your spending.';
    } else if (exceeded) {
      message = 'Budget exceeded! Review your spending.';
    } else if (spent >= budget) {
      message = 'Budget reached! You have used your entire budget.';
    } else if (spent >= budget * 0.8) {
      message = 'You are approaching your budget limit.';
    } else {
      message = 'You are doing well. Keep tracking your spending!';
    }

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: AppTheme.surfaceLight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Budget progress',
                  style: TextStyle(
                    color: AppTheme.textPrimary,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
              Text(
                '${(progress * 100).toStringAsFixed(0)}%',
                style: TextStyle(
                  color: progressColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 9,
              backgroundColor: AppTheme.surfaceLight,
              valueColor: AlwaysStoppedAnimation<Color>(
                progressColor,
              ),
            ),
          ),
          const SizedBox(height: 14),
          Text(
            message,
            style: TextStyle(
              color: reached
                  ? AppTheme.danger
                  : AppTheme.textSecondary,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Spent: ${formatAmount(spent)} of ${formatAmount(budget)}',
            style: const TextStyle(
              color: AppTheme.textSecondary,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}