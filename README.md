# Student Budget Tracker

> Student Budget Tracker is a Flutter mobile application designed to help university students manage their finances by recording daily expenses, setting budgets, monitoring spending habits, and tracking their remaining balance.

## Project Overview

- **Author:** Abdul-barr Anjorin
- **GitHub username:** Anjorin-Ayinde
- **Track:** Mobile (Flutter)
- **Status:** Complete

## Problem Statement

Many university students struggle to manage their finances due to poor expense tracking and budgeting habits. This can lead to overspending and difficulties managing limited financial resources.

Student Budget Tracker provides a simple solution by allowing students to record their expenses, monitor their spending, and manage their budgets effectively.

## Project Objectives

- Help university students track their daily expenses.
- Encourage responsible spending habits.
- Allow students to set weekly and monthly budgets.
- Provide clear summaries of spending and remaining balances.

## Features

- Add and record daily expenses.
- Categorise expenses into different categories.
- View all recorded expenses.
- Monitor total spending.
- Set and manage weekly or monthly budgets.
- View remaining budget.
- Track spending through budget progress indicators.

## Technologies and Tools

- Flutter
- Dart
- Visual Studio Code
- Android Studio
- Git and GitHub

## Project Structure

```text
student_budget_tracker/
├── lib/
│   ├── data/
│   │   └── expense_categories.dart
│   ├── models/
│   │   └── expense.dart
│   ├── screens/
│   │   ├── add_expense_screen.dart
│   │   ├── all_expense_screen.dart
│   │   ├── budget_screen.dart
│   │   └── home_screen.dart
│   ├── utils/
│   │   └── app_theme.dart
│   ├── widgets/
│   │   ├── budget_progress.dart
│   │   ├── expense_tile.dart
│   │   └── summary_card.dart
│   └── main.dart
├── test/
├── android/
├── ios/
├── web/
├── windows/
├── linux/
├── macos/
├── pubspec.yaml
└── README.md
```

## Installation and Setup

### Requirements
- Flutter SDK 
- Dart SDK
- Visual Studio Code
- Andriod Studio
- Andriod Emulator or Physical Andriod device

### Run the app
1. Clone the repository:
   ```bash
   git clone https://github.com/GDG-Bootcamp-26/mobile-anjorin-budgettracker.git
   cd mobile-anjorin-budgettracker
   ```
2. Install dependencies:
   ```bash
   flutter pub get
   ```
3. Start an emulator or connect a device, then run:
   ```bash
   flutter run
   ```
