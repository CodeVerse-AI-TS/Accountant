# 💼 Accountant — Personal & Business Financial Bookkeeping Suite

[![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?logo=flutter)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.x-0175C2?logo=dart)](https://dart.dev)
[![Material 3](https://img.shields.io/badge/Design-Material_3-7C3AED)](https://m3.material.io)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

A modern, offline-first accounting, ledger, and cash-flow management application built with Flutter & Material 3. Designed for freelancers, entrepreneurs, and individuals who need accurate double-entry tracking, tax-deductible expense tracking, and real-time net-worth auditing.

---

## ✨ Features

- **📊 Executive Dashboard**: Instant visibility into Net Worth, Total Liquid Assets, Liabilities, and period Cash Flow.
- **📒 Double-Entry & Ledger Transactions**: Log Income, Expenses, and Transfers between accounts with sub-second responsiveness.
- **🏦 Multi-Account & Wallet Support**: Manage Checking accounts, Credit Cards, High-Yield Savings Vaults, and Cash with automated balance reconciliation.
- **🎯 Visual Budgets & Alerts**: Establish spending limits per category with dynamic warning thresholds and progress indicators.
- **📈 Financial Analytics**: Category distribution breakdowns, savings rate percentages, and tax write-off accumulators.
- **🧾 Tax-Deductible Tagging**: One-tap categorization for business expenses to streamline end-of-year tax filing.
- **📤 Audit CSV Export**: Instant RFC 4180 CSV export ready for import into Excel, Google Sheets, or CPA software.
- **🌓 Dynamic Adaptive Theming**: Seamless support for both Executive Navy Light and OLED Deep Space Dark themes.

---

## 🏛️ Clean Architecture Structure

```
lib/
├── core/
│   ├── theme/          # Financial theme design system (Navy, Emerald, Rose)
│   └── utils/          # Currency, number compacting, and date formatters
├── models/
│   ├── account.dart    # Holding wallets (Bank, Cash, Card, Savings)
│   ├── category.dart   # Standard and custom classification tags
│   ├── transaction.dart# Ledger entries (Income, Expense, Transfer)
│   └── budget.dart     # Monthly spending thresholds
├── data/
│   └── seed_data.dart  # Prepopulated demonstration accounts and transactions
├── services/
│   └── export_service.dart # Standard CSV export generator
├── state/
│   └── ledger_state.dart   # Central reactive ChangeNotifier state manager
├── screens/
│   ├── nav_shell.dart      # Material 3 five-tab bottom navigation shell
│   ├── dashboard_screen.dart # Net worth hero & quick actions
│   ├── transactions_screen.dart # Searchable & filterable ledger log
│   ├── add_transaction_modal.dart # Interactive transaction recorder
│   ├── accounts_screen.dart # Multi-account balance manager
│   ├── budgets_screen.dart  # Spending caps and progress bars
│   └── analytics_screen.dart # Cash-flow trends and tax write-off metrics
└── widgets/
    ├── balance_card.dart   # Hero gradient net worth component
    └── transaction_tile.dart # Reusable ledger row component
```

---

## 🚀 Getting Started

### Prerequisites
- Flutter SDK `^3.14.0`
- Dart SDK `^3.0.0`

### Running Locally
```bash
# Clone the repository
git clone https://github.com/CodeVerse-AI-TS/accountant.git
cd accountant

# Fetch dependencies
flutter pub get

# Run on your connected device or emulator
flutter run
```

### Running Test Suite
```bash
# Run unit tests and widget smoke tests
flutter test
```

---

## 🛡️ License
Distributed under the MIT License. Developed with pride by [CodeVerse-AI-TS](https://github.com/CodeVerse-AI-TS).
