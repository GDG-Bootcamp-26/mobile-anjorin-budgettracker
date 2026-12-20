# Student Budget Tracker

**Student:** Abdul-Barr Anjorin

**Project:** Project 4 - Student Budget Tracker

**Technology:** Flutter and Dart

## Overview

Student Budget Tracker is a mobile application designed to
help university students manage their spending.

The application allows students to record daily expenses,
organize spending into categories, set a budget, and monitor
their remaining balance.

## Features

- View total expenses.
- Set a weekly or monthly budget.
- Calculate the remaining budget automatically.
- Record expenses with descriptions, amounts, categories,
  and dates.
- View recent expenses.
- View all recorded expenses.
- Organize spending into six predefined categories.
- Display a message when spending reaches or exceeds
  the budget.
- Validate expense descriptions and amounts.

## Expense Categories

- Food
- Transportation
- Mobile Data
- Academic Materials
- Personal Expenses
- Other

## Technologies Used

- Flutter
- Dart
- Material Design

## Project Structure

The application source code is located in the `lib` folder.

- `main.dart`: Application entry point and shared state.
- `models/expense.dart`: Expense model and calculation helpers.
- `data/expense_categories.dart`: Expense category definitions.
- `screens/`: Application screens.
- `widgets/`: Reusable interface components.
- `utils/app_theme.dart`: Application theme.

## Setup Instructions

1. Install Flutter and configure the Flutter development
   environment.
2. Clone or download the project source code.
3. Open a terminal in the project directory.
4. Run:

   flutter pub get

5. Start an available emulator or connect a device.
6. Run:

   flutter run

## Data Storage

The current implementation stores expenses and budget
settings in memory.

Data is reset when the application is restarted.

No backend or database is required for this version.

## Budget Calculation

Remaining budget is calculated by subtracting the total
expenses recorded within the selected budget period from
the budget amount.

## Future Improvements

- Local data persistence.
- Spending charts.
- Savings goals.
- Automated notifications.

These features are outside the scope of the current MVP.