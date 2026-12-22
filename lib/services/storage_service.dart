import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/expense.dart';

class StorageService {
  static const String _expensesKey = 'expenses';
  static const String _budgetKey = 'budget';
  static const String _budgetPeriodKey = 'budgetPeriod';

  // Save expenses
  static Future<void> saveExpenses(List<Expense> expenses) async {
    final prefs = await SharedPreferences.getInstance();

    final expensesJson = expenses.map((expense) {
      return expense.toJson();
    }).toList();

    await prefs.setString(
      _expensesKey,
      jsonEncode(expensesJson),
    );
  }

  // Load expenses
  static Future<List<Expense>> loadExpenses() async {
    final prefs = await SharedPreferences.getInstance();

    final storedExpenses = prefs.getString(_expensesKey);

    if (storedExpenses == null) {
      return [];
    }

    final List<dynamic> decoded = jsonDecode(storedExpenses);

    return decoded.map((expense) {
      return Expense.fromJson(expense);
    }).toList();
  }

  // Save budget
  static Future<void> saveBudget(double budget) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble(_budgetKey, budget);
  }

  // Load budget
  static Future<double> loadBudget() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getDouble(_budgetKey) ?? 50000;
  }

  // Save budget period
  static Future<void> saveBudgetPeriod(BudgetPeriod period) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString(
      _budgetPeriodKey,
      period.name,
    );
  }

  // Load budget period
  static Future<BudgetPeriod> loadBudgetPeriod() async {
    final prefs = await SharedPreferences.getInstance();

    final storedPeriod = prefs.getString(_budgetPeriodKey);

    return BudgetPeriod.values.firstWhere(
      (period) => period.name == storedPeriod,
      orElse: () => BudgetPeriod.monthly,
    );
  }
}