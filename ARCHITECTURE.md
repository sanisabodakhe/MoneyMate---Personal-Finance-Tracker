# MoneyMate - Architecture Overview

## 🏗️ Application Architecture

```
┌─────────────────────────────────────────────────────────────┐
│                     UI Layer (Screens)                      │
├─────────────────────────────────────────────────────────────┤
│ • DashboardScreen          • TransactionListScreen          │
│ • AddTransactionScreen     • TransactionDetailScreen        │
│ • BudgetScreen             • SettingsScreen                 │
└──────────────┬──────────────────────────────┬───────────────┘
               │                              │
┌──────────────▼──────────────────────────────▼───────────────┐
│              Widget Layer (Reusable Components)             │
├─────────────────────────────────────────────────────────────┤
│ • TransactionCard         • SummaryCard                     │
│ • BudgetCard              • Charts (Pie, Bar)               │
│ • Custom Theme Widgets                                      │
└──────────────┬──────────────────────────────┬───────────────┘
               │                              │
┌──────────────▼──────────────────────────────▼───────────────┐
│             State Management Layer (Providers)             │
├─────────────────────────────────────────────────────────────┤
│ • FinanceProvider (Transactions, Income/Expense)           │
│ • BudgetProvider (Budgets, Spending Limits)                │
│ • ThemeProvider (Theme Settings)                           │
└──────────────┬──────────────────────────────┬───────────────┘
               │                              │
┌──────────────▼──────────────────────────────▼───────────────┐
│                 Data Layer (Database)                       │
├─────────────────────────────────────────────────────────────┤
│         HiveDatabase (Database Operations)                  │
│ ┌─────────────────┬─────────────────┬─────────────────────┐ │
│ │ Transactions Box│ Budgets Box     │ Settings Box       │ │
│ │ (TypeAdapter 0) │ (TypeAdapter 1) │ (Simple Key-Value) │ │
│ └─────────────────┴─────────────────┴─────────────────────┘ │
│         Hive (Local Database Engine)                        │
└─────────────────────────────────────────────────────────────┘
```

## 📱 Data Flow Architecture

```
User Action
    │
    ▼
UI Widget (Screen/Widget)
    │
    ▼
Provider (ChangeNotifier)
    │
    ├─► Update State
    │
    ├─► Calculate Values
    │
    └─► Call Database
        │
        ▼
    HiveDatabase (CRUD Operations)
        │
        ▼
    Hive Local Storage
        │
        └─► Save/Update/Retrieve Data
```

## 🔄 State Management Flow

```
┌─────────────────────────────────────────────────────────────┐
│                    User Interaction                         │
└────────────────────┬────────────────────────────────────────┘
                     │
                     ▼
        ┌────────────────────────────────┐
        │   Provider (Controller)        │
        │  • FinanceProvider             │
        │  • BudgetProvider              │
        │  • ThemeProvider               │
        └──────┬──────────────┬──────────┘
               │              │
               ▼              ▼
        ┌─────────────┐  ┌──────────────┐
        │  Database   │  │   notifyAll  │
        │  Operation  │  │   Listeners  │
        └─────────────┘  └──────┬───────┘
                                │
                                ▼
                        ┌──────────────────┐
                        │  UI Re-renders   │
                        │  (build widgets) │
                        └──────────────────┘
```

## 📦 Module Dependency Graph

```
main.dart
    │
    ├──► theme/app_theme.dart
    │
    ├──► screens/export.dart
    │    ├──► screens/dashboard_screen.dart
    │    ├──► screens/transaction_list_screen.dart
    │    ├──► screens/add_transaction_screen.dart
    │    ├──► screens/budget_screen.dart
    │    ├──► screens/settings_screen.dart
    │    └──► screens/transaction_detail_screen.dart
    │
    ├──► providers/export.dart
    │    ├──► providers/finance_provider.dart
    │    ├──► providers/budget_provider.dart
    │    └──► providers/theme_provider.dart
    │
    ├──► models/export.dart
    │    ├──► models/transaction.dart
    │    ├──► models/budget.dart
    │    └──► models/category.dart
    │
    └──► database/hive_database.dart
         └──► models/export.dart
```

## 🔗 Transaction Flow Diagram

```
Add Transaction Flow:
┌─────────────┐
│  User Input │
└──────┬──────┘
       │
       ▼
┌──────────────────────────┐
│ AddTransactionScreen     │
│ Validates Input          │
└──────┬───────────────────┘
       │
       ▼
┌──────────────────────────┐
│ FinanceProvider          │
│ .addTransaction()        │
└──────┬───────────────────┘
       │
       ├──► Generate UUID
       │
       ├──► Create Transaction Object
       │
       ├──► Save to HiveDatabase
       │
       ├──► Update local list
       │
       └──► notifyListeners()
            │
            ▼
        ┌──────────────────┐
        │ UI Rebuilds      │
        │ (Dashboard show) │
        └──────────────────┘
```

## 📊 Budget Tracking Flow

```
Budget Spent Calculation:
┌───────────────────────────────┐
│ Get Transactions by Category  │
└──────────┬────────────────────┘
           │
           ▼
┌───────────────────────────────┐
│ Filter by Current Month       │
└──────────┬────────────────────┘
           │
           ▼
┌───────────────────────────────┐
│ Filter by Expense Type        │
└──────────┬────────────────────┘
           │
           ▼
┌───────────────────────────────┐
│ Sum Amounts by Category       │
└──────────┬────────────────────┘
           │
           ▼
┌───────────────────────────────┐
│ Update Budget.spent           │
│ in BudgetProvider             │
└──────────┬────────────────────┘
           │
           ▼
┌───────────────────────────────┐
│ Compare with limit            │
│ Determine exceeded status     │
└───────────────────────────────┘
```

## 🗄️ Database Schema

```
Hive Storage Structure:

┌─────────────────────────────────────────────┐
│         Transactions Box (TypeId: 0)        │
├─────────────────────────────────────────────┤
│ Key: UUID                                   │
│ Value: Transaction Object                   │
│   - id: String                              │
│   - title: String                           │
│   - amount: double                          │
│   - type: TransactionType (enum)            │
│   - category: String                        │
│   - dateTime: DateTime                      │
│   - description: String?                    │
└─────────────────────────────────────────────┘

┌─────────────────────────────────────────────┐
│         Budgets Box (TypeId: 1)             │
├─────────────────────────────────────────────┤
│ Key: UUID                                   │
│ Value: Budget Object                        │
│   - id: String                              │
│   - category: String                        │
│   - limit: double                           │
│   - month: String (YYYY-MM)                 │
│   - spent: double (calculated)              │
└─────────────────────────────────────────────┘

┌─────────────────────────────────────────────┐
│         Settings Box (String Key-Value)     │
├─────────────────────────────────────────────┤
│ Key: "themeMode"                            │
│ Value: String (light/dark/system)           │
└─────────────────────────────────────────────┘
```

## 🎨 UI Component Hierarchy

```
MaterialApp
    │
    └─► MultiProvider (Providers)
            │
            └─► MainNavigationScreen
                    │
                    ├─► NavigationBar
                    │   ├── Dashboard (Tab 0)
                    │   ├── Transactions (Tab 1)
                    │   └── Budgets (Tab 2)
                    │
                    └─► Body (Selected Screen)
                        │
                        ├─► DashboardScreen
                        │   ├── Month Selector
                        │   ├── Summary Cards
                        │   ├── Budget Alerts
                        │   ├── Charts
                        │   └── Recent Transactions
                        │
                        ├─► TransactionListScreen
                        │   ├── Filter Button
                        │   ├── Transaction List
                        │   │   └── TransactionCard
                        │   └── FAB (Add)
                        │
                        └─► BudgetScreen
                            ├── Budget List
                            │   └── BudgetCard
                            └── FAB (Add)
```

## 🔐 Data Validation Layer

```
User Input
    │
    ▼
┌──────────────────────────────────┐
│ Screen-level Validation          │
│ • Title not empty                │
│ • Amount > 0                      │
│ • Category selected               │
│ • Date valid                      │
└──────┬───────────────────────────┘
       │
       ▼ (if valid)
┌──────────────────────────────────┐
│ Provider-level Processing        │
│ • Generate UUID                  │
│ • Create objects                 │
│ • Calculations                   │
└──────┬───────────────────────────┘
       │
       ▼
┌──────────────────────────────────┐
│ Database Operation               │
│ • Hive save/update               │
│ • Error handling                 │
└──────────────────────────────────┘
```

## 📱 Navigation Routes

```
/ (Main - Dashboard)
├── /dashboard
├── /transactions
├── /add-transaction
├── /transaction-detail?id={uuid}
├── /budgets
├── /add-budget
└── /settings
```

## 🔄 Update Cycle

```
Time ─────────────────────────────────────────────────►

User Action
    │
    ▼
Provider Updates State
    │
    ▼
notifyListeners()
    │
    ▼
Widgets Rebuild
    │
    ▼
UI Displays New Data
    │
    ▼
[Ready for next action]
```

## 💾 Data Persistence Cycle

```
App Launch
    │
    ▼
HiveDatabase.initializeHive()
    │
    ├── Register Adapters
    │
    ├── Open Boxes
    │   ├── transactions
    │   ├── budgets
    │   └── settings
    │
    └── Load Data into Memory
        │
        ▼
    Providers Initialize with Data
        │
        ▼
    UI Renders
        │
        ▼
    User Makes Changes
        │
        ▼
    HiveDatabase Persists Changes
        │
        └── [Cycle continues]
```

## 🚀 Performance Optimization

```
Query Optimization:
├── Index on dateTime (for sorting)
├── Index on category (for filtering)
├── Cache category totals
└── Lazy load chart data

Memory Optimization:
├── Keep transactions in memory
├── Dispose unused providers
├── Limit chart redraw
└── Efficient widget builds

UI Optimization:
├── Provider selector for partial updates
├── Const widgets where possible
├── Hot reload enabled
└── Efficient list rendering
```

## 🔌 Plugin Architecture

```
Hive Adapters
├── TransactionAdapter (TypeId: 0)
├── TransactionTypeAdapter (TypeId: 2)
└── BudgetAdapter (TypeId: 1)

External Packages
├── provider (State Management)
├── fl_chart (Visualization)
├── hive_flutter (Database)
├── intl (Formatting)
└── uuid (ID Generation)
```

---

**MoneyMate Architecture v1.0** | Clean, scalable Flutter application architecture
