import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';

import 'package:student_budget_tracker/main.dart';

void main() {
  testWidgets('Student Budget Tracker launches successfully',
      (WidgetTester tester) async {
    await tester.pumpWidget(const StudentBudgetTrackerApp());

    expect(find.byType(MaterialApp), findsOneWidget);
    expect(find.byType(BudgetTrackerRoot), findsOneWidget);
  });
}