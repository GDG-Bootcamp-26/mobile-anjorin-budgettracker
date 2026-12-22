enum BudgetPeriod {
  weekly,
  monthly,
}

extension BudgetPeriodExtension on BudgetPeriod {
  String get label {
    switch (this) {
      case BudgetPeriod.weekly:
        return 'Weekly';
      case BudgetPeriod.monthly:
        return 'Monthly';
    }
  }
}

class Expense {
  final String id;
  final String description;
  final double amount;
  final String category;
  final DateTime date;

  Expense({
    required this.id,
    required this.description,
    required this.amount,
    required this.category,
    required this.date,
  });

  // Convert expense to JSON for storage
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'description': description,
      'amount': amount,
      'category': category,
      'date': date.toIso8601String(),
    };
  }

  // Recreate expense from stored JSON
  factory Expense.fromJson(Map<String, dynamic> json) {
    return Expense(
      id: json['id'],
      description: json['description'],
      amount: (json['amount'] as num).toDouble(),
      category: json['category'],
      date: DateTime.parse(json['date']),
    );
  }
}

List<Expense> filterExpensesForPeriod(
  List<Expense> expenses,
  BudgetPeriod period, {
  DateTime? referenceDate,
}) {
  final now = referenceDate ?? DateTime.now();

  late DateTime start;
  late DateTime end;

  if (period == BudgetPeriod.weekly) {
    final today = DateTime(now.year, now.month, now.day);

    start = today.subtract(
      Duration(days: today.weekday - 1),
    );

    end = start.add(const Duration(days: 7));
  } else {
    start = DateTime(now.year, now.month, 1);

    end = DateTime(now.year, now.month + 1, 1);
  }

  return expenses.where((expense) {
    return !expense.date.isBefore(start) &&
        expense.date.isBefore(end);
  }).toList();
}

double calculateTotal(List<Expense> expenses) {
  return expenses.fold(
    0.0,
    (total, expense) => total + expense.amount,
  );
}

String formatAmount(double amount) {
  final parts = amount.toStringAsFixed(2).split('.');
  final wholeNumber = parts[0];
  final decimal = parts[1];

  final buffer = StringBuffer();

  for (int i = 0; i < wholeNumber.length; i++) {
    if (i > 0 && (wholeNumber.length - i) % 3 == 0) {
      buffer.write(',');
    }

    buffer.write(wholeNumber[i]);
  }

  if (decimal == '00') {
    return '₦$buffer';
  }

  return '₦$buffer.$decimal';
}