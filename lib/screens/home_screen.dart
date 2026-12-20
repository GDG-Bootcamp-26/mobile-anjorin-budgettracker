import 'package:flutter/material.dart';

import '../models/expense.dart';
import '../utils/app_theme.dart';
import '../widgets/budget_progress.dart';
import '../widgets/expense_tile.dart';
import '../widgets/summary_card.dart';

class HomeScreen extends StatelessWidget {
  final List<Expense> expenses;
  final double budget;
  final BudgetPeriod period;

  final VoidCallback onAddExpense;
  final VoidCallback onViewAllExpenses;
  final VoidCallback onManageBudget;

  const HomeScreen({
    super.key,
    required this.expenses,
    required this.budget,
    required this.period,
    required this.onAddExpense,
    required this.onViewAllExpenses,
    required this.onManageBudget,
  });

  @override
  Widget build(BuildContext context) {
    final periodExpenses = filterExpensesForPeriod(
      expenses,
      period,
    );

    final totalSpent = calculateTotal(periodExpenses);

    final remaining = budget - totalSpent;

    final recentExpenses = List<Expense>.from(expenses)
      ..sort((a, b) => b.date.compareTo(a.date));

    final displayedExpenses = recentExpenses.take(4).toList();

    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(22, 22, 22, 0),
              sliver: SliverToBoxAdapter(
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'STUDENT BUDGET TRACKER',
                            style: TextStyle(
                              color: AppTheme.primary,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1.5,
                            ),
                          ),
                          const SizedBox(height: 9),
                          const Text(
                            'My finances',
                            style: TextStyle(
                              color: AppTheme.textPrimary,
                              fontSize: 27,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            '${period.label} overview',
                            style: const TextStyle(
                              color: AppTheme.textSecondary,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: AppTheme.primary.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Icon(
                        Icons.account_balance_wallet_outlined,
                        color: AppTheme.primary,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Financial summary
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(22, 25, 22, 0),
              sliver: SliverToBoxAdapter(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final cardWidth =
                        (constraints.maxWidth - 12) / 2;

                    return Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: [
                        SizedBox(
                          width: cardWidth,
                          child: SummaryCard(
                            title: 'Total spent',
                            amount: formatAmount(totalSpent),
                            icon: Icons.trending_down,
                            accentColor: const Color(0xFFFF6B81),
                            subtitle: period.label,
                          ),
                        ),
                        SizedBox(
                          width: cardWidth,
                          child: SummaryCard(
                            title: 'My budget',
                            amount: formatAmount(budget),
                            icon: Icons.account_balance_wallet,
                            accentColor: AppTheme.primary,
                            subtitle: period.label,
                          ),
                        ),
                        SizedBox(
                          width: constraints.maxWidth,
                          child: SummaryCard(
                            title: 'Remaining budget',
                            amount: formatAmount(remaining),
                            icon: Icons.savings_outlined,
                            accentColor: remaining < 0
                                ? AppTheme.danger
                                : const Color(0xFF54A0FF),
                            subtitle: remaining < 0
                                ? 'You have exceeded your budget'
                                : 'Available to spend',
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),

            // Budget progress
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(22, 22, 22, 0),
              sliver: SliverToBoxAdapter(
                child: BudgetProgress(
                  spent: totalSpent,
                  budget: budget,
                ),
              ),
            ),

            // Quick actions
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(22, 22, 22, 0),
              sliver: SliverToBoxAdapter(
                child: Row(
                  children: [
                    Expanded(
                      child: _ActionButton(
                        icon: Icons.add,
                        label: 'Add expense',
                        filled: true,
                        onTap: onAddExpense,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _ActionButton(
                        icon: Icons.tune,
                        label: 'Manage budget',
                        filled: false,
                        onTap: onManageBudget,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Recent expenses heading
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(22, 30, 22, 0),
              sliver: SliverToBoxAdapter(
                child: Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'Recent expenses',
                        style: TextStyle(
                          color: AppTheme.textPrimary,
                          fontSize: 19,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    TextButton(
                      onPressed: onViewAllExpenses,
                      child: const Text(
                        'See all',
                        style: TextStyle(
                          color: AppTheme.primary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Recent expense list
            if (displayedExpenses.isEmpty)
              const SliverPadding(
                padding: EdgeInsets.fromLTRB(22, 10, 22, 30),
                sliver: SliverToBoxAdapter(
                  child: _EmptyExpenses(),
                ),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(22, 10, 22, 30),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      return ExpenseTile(
                        expense: displayedExpenses[index],
                      );
                    },
                    childCount: displayedExpenses.length,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool filled;
  final VoidCallback onTap;

  const _ActionButton({
    required this.icon,
    required this.label,
    required this.filled,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 52,
      child: ElevatedButton.icon(
        onPressed: onTap,
        icon: Icon(icon, size: 19),
        label: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            label,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 12,
            ),
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor:
              filled ? AppTheme.primary : AppTheme.surface,
          foregroundColor:
              filled ? AppTheme.background : AppTheme.textPrimary,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 10),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
            side: BorderSide(
              color: filled
                  ? AppTheme.primary
                  : AppTheme.surfaceLight,
            ),
          ),
        ),
      ),
    );
  }
}

class _EmptyExpenses extends StatelessWidget {
  const _EmptyExpenses();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Column(
        children: [
          Icon(
            Icons.receipt_long_outlined,
            size: 45,
            color: AppTheme.textSecondary,
          ),
          SizedBox(height: 14),
          Text(
            'No expenses recorded yet',
            style: TextStyle(
              color: AppTheme.textPrimary,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 7),
          Text(
            'Add your first expense to get started.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppTheme.textSecondary,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}