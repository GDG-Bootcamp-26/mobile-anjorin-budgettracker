import 'package:flutter/material.dart';

class ExpenseCategory {
  final String name;
  final IconData icon;
  final Color color;

  const ExpenseCategory({
    required this.name,
    required this.icon,
    required this.color,
  });
}

const List<ExpenseCategory> expenseCategories = [
  ExpenseCategory(
    name: 'Food',
    icon: Icons.restaurant,
    color: Color(0xFFFF9F43),
  ),
  ExpenseCategory(
    name: 'Transportation',
    icon: Icons.directions_bus,
    color: Color(0xFF54A0FF),
  ),
  ExpenseCategory(
    name: 'Mobile Data',
    icon: Icons.wifi,
    color: Color(0xFF9B59B6),
  ),
  ExpenseCategory(
    name: 'Academic Materials',
    icon: Icons.menu_book,
    color: Color(0xFF1DD1A1),
  ),
  ExpenseCategory(
    name: 'Personal Expenses',
    icon: Icons.shopping_bag,
    color: Color(0xFFFF6B81),
  ),
  ExpenseCategory(
    name: 'Other',
    icon: Icons.category,
    color: Color(0xFF8395A7),
  ),
];

ExpenseCategory getCategoryDetails(String name) {
  return expenseCategories.firstWhere(
    (category) => category.name == name,
    orElse: () => expenseCategories.last,
  );
}