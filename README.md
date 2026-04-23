# MoneyMate - Personal Finance Tracker

A comprehensive Flutter application for personal finance tracking with income/expense management, budget tracking, and visual analytics.

## Features

### 📊 Dashboard
- **Monthly Summary**: View total income, expenses, and balance at a glance
- **Expense Breakdown**: Interactive pie chart showing expense distribution by category
- **Budget Alerts**: Real-time warnings when budget limits are exceeded
- **Recent Transactions**: Quick view of the latest 5 transactions
- **Month Navigation**: Easily switch between different months to view historical data

### 💰 Transaction Management
- **Add Transactions**: Record income and expense transactions with ease
- **Categorized Spending**: Organize transactions into predefined categories
  - **Expense Categories**: Food, Travel, Bills, Entertainment, Shopping, Health, Education, Other
  - **Income Categories**: Salary, Freelance, Investment, Bonus, Other
- **Transaction History**: Complete list of all transactions with filtering options
- **Transaction Details**: View full details of any transaction
- **Quick Actions**: Delete transactions directly from the list

### 📈 Budget Management
- **Budget Planning**: Set budget limits for each expense category
- **Spent Tracking**: Automatic tracking of spending against budget limits
- **Visual Progress**: Progress bars showing spending percentage
- **Exceeded Alerts**: Prominent notifications when budget limits are exceeded
- **Monthly Budgets**: Budgets automatically reset each month

### 🎨 Visualization
- **Pie Chart**: Visual breakdown of expenses by category
- **Category Breakdown**: Detailed list view of spending by category
- **Modern UI**: Clean, minimalist design with smooth animations

### 🌓 Theme Support
- **Dark Mode**: Full dark mode support for comfortable viewing
- **Light Mode**: Professional light theme
- **System Theme**: Auto-detect system theme preference

### 💾 Local Storage
- **Hive Database**: Fast, efficient local storage using Hive
- **No Cloud Required**: All data stored locally on device
- **Data Persistence**: Data persists across app sessions

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── database/
│   └── hive_database.dart    # Local database operations
├── models/
│   ├── transaction.dart      # Transaction model & Hive adapter
│   ├── transaction.g.dart    # Generated adapter
│   ├── budget.dart           # Budget model & Hive adapter
│   ├── budget.g.dart         # Generated adapter
│   ├── category.dart         # Category definitions
│   └── export.dart           # Model exports
├── providers/
│   ├── finance_provider.dart # Finance state management
│   ├── budget_provider.dart  # Budget state management
│   ├── theme_provider.dart   # Theme state management
│   └── export.dart           # Provider exports
├── screens/
│   ├── dashboard_screen.dart         # Main dashboard
│   ├── transaction_list_screen.dart  # Transactions list
│   ├── add_transaction_screen.dart   # Add/edit transaction
│   ├── transaction_detail_screen.dart# Transaction details
│   ├── budget_screen.dart            # Budget management
│   ├── settings_screen.dart          # App settings
│   └── export.dart                   # Screen exports
├── widgets/
│   ├── transaction_card.dart    # Transaction UI component
│   ├── summary_card.dart        # Summary statistics card
│   ├── budget_card.dart         # Budget progress card
│   ├── charts.dart              # Chart visualizations
│   └── export.dart              # Widget exports
├── theme/
│   └── app_theme.dart           # Material Design theme
├── utils/
│   ├── constants.dart           # App constants
│   └── formatter_util.dart      # Formatting utilities
└── test/
    └── widget_test.dart         # Widget tests
```

## Architecture

### MVC + Provider Pattern
- **Model**: Data classes (Transaction, Budget, Category)
- **View**: UI screens and widgets
- **Controller**: Provider classes managing state
- **State Management**: Provider package for reactive updates

### State Management (Provider)
1. **FinanceProvider**: Manages transactions, income, expenses
2. **BudgetProvider**: Manages budgets and spending limits
3. **ThemeProvider**: Manages app theme

### Database Layer (Hive)
- **HiveDatabase**: Centralized database operations
- **Transactions Box**: Stores all financial transactions
- **Budgets Box**: Stores budget configurations
- **Settings Box**: Stores app preferences

## Getting Started

### Prerequisites
- Flutter SDK (3.11.5 or higher)
- Dart SDK (3.11.5 or higher)
- Android Studio / Xcode (for emulator)

### Installation

1. **Navigate to Project**
```bash
cd moneymate
```

2. **Get Dependencies**
```bash
flutter pub get
```

3. **Run the App**
```bash
flutter run
```

### For Web/Desktop
```bash
# Web
flutter run -d chrome

# Windows
flutter run -d windows

# macOS
flutter run -d macos
```

## Dependencies

```yaml
provider: ^6.0.0          # State management
hive: ^2.2.3             # Local database
hive_flutter: ^1.1.0     # Hive Flutter integration
fl_chart: ^0.65.0        # Chart visualization
intl: ^0.19.0            # Internationalization & formatting
uuid: ^4.0.0             # Unique ID generation
```

## Usage Guide

### Adding a Transaction

1. Open the **Transactions** tab
2. Click the **"Add Transaction"** button (FAB)
3. Select transaction type (Income/Expense)
4. Enter transaction details:
   - Title: Transaction description
   - Amount: Transaction amount
   - Category: Select from available categories
   - Date: Pick transaction date
   - Description (optional): Add notes
5. Click **Save**

### Managing Budgets

1. Open the **Budgets** tab
2. Click **"Add Budget"** to create new budget
3. Select category and set monthly limit
4. View progress bars showing spending against limits
5. Budgets automatically reset each month

### Viewing Dashboard

1. Open the **Dashboard** tab (default)
2. View summary cards (Income, Expense, Balance)
3. Check budget alerts if any limits exceeded
4. See pie chart breakdown of expenses
5. Navigate between months using arrows

### Changing Theme

1. Go to **Settings** (gear icon)
2. Select desired theme:
   - System: Follow device theme
   - Light: Light theme
   - Dark: Dark theme

## Key Features Explained

### Smart Categories
- Predefined categories for common transactions
- Income categories: Salary, Freelance, Investment, Bonus
- Expense categories: Food, Travel, Bills, Entertainment, Shopping, Health, Education

### Budget Alerts
- Real-time notifications when spending exceeds budget
- Visual indicators (red progress bars) for exceeded budgets
- Dashboard alerts showing all exceeded categories

### Monthly Summary
- Automatic aggregation of transactions by month
- Easy month navigation to view historical data
- Maintains separate budgets per month

### Data Visualization
- Pie chart showing expense distribution
- Category-wise breakdown with amounts
- Percentage calculations for easy analysis

## Data Models

### Transaction
```dart
Transaction {
  String id;
  String title;
  double amount;
  TransactionType type;     // income or expense
  String category;
  DateTime dateTime;
  String? description;
}
```

### Budget
```dart
Budget {
  String id;
  String category;
  double limit;
  String month;            // YYYY-MM format
  double spent;            // Auto-calculated
}
```

### Category
```dart
Category {
  String name;
  IconData icon;
  Color color;
}
```

## Database Schema

### Transactions Box (Hive)
- Key: Transaction ID (UUID)
- Value: Transaction object
- Adapter Type ID: 0

### Budgets Box (Hive)
- Key: Budget ID (UUID)
- Value: Budget object
- Adapter Type ID: 1

### Settings Box (Hive)
- Key: Setting name (String)
- Value: Setting value

## Performance

- **App Size**: ~50-80 MB (varies by platform)
- **Database Performance**: O(1) lookups with Hive
- **UI Performance**: 60 FPS with optimized widgets
- **Memory Usage**: ~80-120 MB average

## Customization

### Add New Category
Edit `lib/models/category.dart`:
```dart
Category(
  name: 'Your Category',
  icon: Icons.icon_name,
  color: const Color(0xFFHEXCODE),
)
```

### Change Theme Colors
Edit `lib/theme/app_theme.dart`:
```dart
static const Color primaryColor = Color(0xFF6366F1);
// Modify hex colors as needed
```

### Modify Budget Period
Edit `lib/providers/budget_provider.dart`:
```dart
// Change _getCurrentMonth() logic for different periods
```

## Testing

Run widget tests:
```bash
flutter test
```

Run specific test:
```bash
flutter test test/widget_test.dart
```

## Troubleshooting

### App Crashes on Startup
- Clear app data
- Run `flutter clean`
- Run `flutter pub get`
- Run `flutter run`

### Database Issues
- Remove app and reinstall
- Delete app data: Settings > Apps > MoneyMate > Storage > Clear Data
- Hive will auto-initialize on next launch

### Performance Issues
- Close other apps
- Restart device
- Rebuild app: `flutter run --release`

### Build Issues on Windows
- Ensure Developer Mode is enabled: `start ms-settings:developers`
- Run: `flutter config --enable-windows-desktop`

## Best Practices

1. **Regular Usage**: Add transactions immediately for accuracy
2. **Budget Planning**: Review budgets monthly and adjust as needed
3. **Category Consistency**: Use same categories for consistent reporting
4. **Monthly Review**: Check dashboard at month-end for analysis

## Navigation Flow

```
Main Navigation (BottomNavigationBar)
├── Dashboard Tab
│   ├── Month Selector
│   ├── Summary Cards (Income/Expense)
│   ├── Budget Alerts
│   ├── Charts & Visualization
│   └── Recent Transactions → Transaction Detail
│
├── Transactions Tab
│   ├── Transaction List
│   ├── Filter Options
│   ├── Transaction Card → Transaction Detail
│   └── FAB → Add Transaction
│
├── Budgets Tab
│   ├── Budget List
│   ├── Budget Progress Cards
│   └── FAB → Add Budget
│
└── Settings (Menu)
    ├── Theme Selection
    ├── Data Management
    └── About
```

## File Sizes & Import Details

| File | Size | Purpose |
|------|------|---------|
| main.dart | 2.5 KB | App initialization & routing |
| finance_provider.dart | 4.2 KB | Transaction state management |
| hive_database.dart | 5.1 KB | Database operations |
| dashboard_screen.dart | 6.8 KB | Main dashboard UI |
| app_theme.dart | 4.5 KB | Theme configuration |

## Release Build

Build production-ready app:

```bash
# Android
flutter build apk --release

# iOS
flutter build ios --release

# Windows
flutter build windows --release

# Web
flutter build web --release
```

## Version Information

- **Flutter Version**: 3.11.5+
- **Dart Version**: 3.11.5+
- **Min SDK (Android)**: API 21 (Android 5.0)
- **Min iOS Version**: 11.0

## Future Enhancement Ideas

- [ ] Recurring transactions
- [ ] Data export (CSV, PDF)
- [ ] Goals tracking
- [ ] Multi-currency support
- [ ] Cloud backup/sync
- [ ] Advanced search/filter
- [ ] Custom categories
- [ ] Spending trends
- [ ] Push notifications
- [ ] Family budgets

## Support

For issues or questions:
1. Check the troubleshooting section
2. Verify Flutter/Dart versions
3. Review dependencies in pubspec.yaml
4. Check app logs: `flutter logs`

## License

This project is provided as-is for educational and personal use.

---

**MoneyMate v1.0.0** | A modern Flutter finance tracking application | Made with ❤️ for better money management
# moneymate

Personal finance tracking app with income/expense management, budget tracking, and visual analytics

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
