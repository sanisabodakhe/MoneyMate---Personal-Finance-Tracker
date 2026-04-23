# MoneyMate - Developer Guide

## 👨‍💻 For Developers

This guide is designed for developers who want to understand, maintain, and extend MoneyMate.

## 📂 Project Structure Deep Dive

### Root Directory
```
moneymate/
├── lib/                      # Main source code
├── test/                     # Unit and widget tests
├── android/                  # Android-specific code
├── ios/                      # iOS-specific code
├── windows/                  # Windows desktop app
├── web/                      # Web version
├── pubspec.yaml              # Dependencies & metadata
├── pubspec.lock              # Locked versions
├── README.md                 # User documentation
├── SETUP.md                  # Setup instructions
├── FEATURES.md               # Feature documentation
├── ARCHITECTURE.md           # Architecture overview
└── analysis_options.yaml     # Dart analysis config
```

### lib/ Directory Structure

```
lib/
├── main.dart                 # App entry point (95 lines)
│
├── database/
│   └── hive_database.dart    # Database operations (165 lines)
│
├── models/
│   ├── transaction.dart      # Transaction model (56 lines)
│   ├── transaction.g.dart    # Hive adapter generated (92 lines)
│   ├── budget.dart           # Budget model (34 lines)
│   ├── budget.g.dart         # Hive adapter generated (45 lines)
│   ├── category.dart         # Category definitions (89 lines)
│   └── export.dart           # Re-export all models (3 lines)
│
├── providers/
│   ├── finance_provider.dart # Finance state (162 lines)
│   ├── budget_provider.dart  # Budget state (118 lines)
│   ├── theme_provider.dart   # Theme state (45 lines)
│   └── export.dart           # Re-export providers (3 lines)
│
├── screens/
│   ├── dashboard_screen.dart         # Dashboard (275 lines)
│   ├── transaction_list_screen.dart  # Transaction list (123 lines)
│   ├── add_transaction_screen.dart   # Add/edit transaction (284 lines)
│   ├── transaction_detail_screen.dart# Details view (146 lines)
│   ├── budget_screen.dart            # Budget management (245 lines)
│   ├── settings_screen.dart          # Settings (106 lines)
│   └── export.dart                   # Re-export screens (6 lines)
│
├── widgets/
│   ├── transaction_card.dart    # Transaction card widget (52 lines)
│   ├── summary_card.dart        # Summary card widget (48 lines)
│   ├── budget_card.dart         # Budget progress card (82 lines)
│   ├── charts.dart              # Pie and bar charts (113 lines)
│   └── export.dart              # Re-export widgets (4 lines)
│
├── theme/
│   └── app_theme.dart           # Material themes (300 lines)
│
├── utils/
│   ├── constants.dart           # App constants (55 lines)
│   └── formatter_util.dart      # Formatting utilities (72 lines)
│
└── test/
    └── widget_test.dart         # Widget tests (20 lines)
```

### Total Statistics
- **Dart Files**: 27
- **Total Lines**: ~2,500 lines of code
- **Total Size**: ~250 KB
- **Dependencies**: 7 major packages

## 🔧 Code Conventions

### Naming Conventions
```dart
// Classes: PascalCase
class TransactionCard { }

// Methods & functions: camelCase
void addTransaction() { }

// Constants: camelCase
const double paddingLarge = 24.0;

// Private members: _leadingUnderscore
int _selectedIndex = 0;

// Files: snake_case
transaction_card.dart
```

### Imports Organization
```dart
// 1. Dart imports
import 'dart:async';

// 2. Flutter imports
import 'package:flutter/material.dart';

// 3. Package imports
import 'package:provider/provider.dart';

// 4. Relative imports
import '../models/export.dart';
```

### Widget Structure
```dart
class MyWidget extends StatelessWidget {
  // 1. Constants
  static const String title = 'My Widget';
  
  // 2. Constructor
  const MyWidget({Key? key}) : super(key: key);
  
  // 3. Build method
  @override
  Widget build(BuildContext context) {
    return Container();
  }
  
  // 4. Helper methods
  Widget _buildChild() => Text('Child');
}
```

## 🏗️ Architecture Patterns

### Provider Pattern
```dart
// In FinanceProvider
class FinanceProvider with ChangeNotifier {
  // 1. Private state
  List<Transaction> _transactions = [];
  
  // 2. Public getters
  List<Transaction> get transactions => _transactions;
  
  // 3. Public methods
  Future<void> addTransaction(...) async {
    // Modify state
    _transactions.add(transaction);
    // Notify listeners
    notifyListeners();
  }
}

// Usage in Widget
Consumer<FinanceProvider>(
  builder: (context, provider, _) {
    return Text('Count: ${provider.transactions.length}');
  },
)
```

### Database Pattern
```dart
class HiveDatabase {
  // 1. Constants
  static const String transactionsBox = 'transactions';
  
  // 2. Static initialization
  static Future<void> initializeHive() async {
    await Hive.initFlutter();
    Hive.registerAdapter(TransactionAdapter());
  }
  
  // 3. Static CRUD operations
  static Future<void> addTransaction(Transaction t) async {
    final box = Hive.box<Transaction>(transactionsBox);
    await box.put(t.id, t);
  }
}
```

## 📝 Common Tasks

### Adding a New Feature

1. **Create Model** (if needed)
```dart
// lib/models/new_model.dart
@HiveType(typeId: 3)
class NewModel extends HiveObject {
  @HiveField(0)
  late String id;
  // ... fields
}
```

2. **Create Provider** (if state needed)
```dart
// lib/providers/new_provider.dart
class NewProvider with ChangeNotifier {
  List<NewModel> _items = [];
  
  Future<void> addItem(NewModel item) async {
    _items.add(item);
    notifyListeners();
  }
}
```

3. **Create Screen/Widget**
```dart
// lib/screens/new_screen.dart
class NewScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('New Screen')),
      body: Consumer<NewProvider>(
        builder: (context, provider, _) {
          return ListView(children: [...]);
        },
      ),
    );
  }
}
```

4. **Update Navigation** in main.dart
```dart
routes: {
  '/new-screen': (context) => const NewScreen(),
}
```

5. **Add Provider** to main.dart
```dart
ChangeNotifierProvider(create: (_) => NewProvider()),
```

### Modifying an Existing Screen

1. Find the screen file: `lib/screens/transaction_list_screen.dart`
2. Update the `build()` method
3. Test changes with hot reload
4. Verify no analysis errors: `flutter analyze`

### Adding a New Category

1. Edit `lib/models/category.dart`
2. Add to appropriate list (income/expense)
3. Provide: name, icon, color
4. Rebuild and test

## 🧪 Testing

### Unit Tests
```dart
test('should add transaction correctly', () {
  final provider = FinanceProvider();
  provider.addTransaction(
    title: 'Test',
    amount: 100.0,
    type: TransactionType.expense,
    category: 'Food',
    dateTime: DateTime.now(),
  );
  
  expect(provider.transactions.length, 1);
});
```

### Widget Tests
```dart
testWidgets('should display dashboard', (WidgetTester tester) async {
  await tester.pumpWidget(const MoneyMateApp());
  
  expect(find.text('Dashboard'), findsOneWidget);
  expect(find.byIcon(Icons.dashboard), findsOneWidget);
});
```

### Running Tests
```bash
# Run all tests
flutter test

# Run specific test
flutter test test/widget_test.dart

# Run with coverage
flutter test --coverage
```

## 🐛 Debugging

### Enable Debug Logging
```dart
// In any provider
print('DEBUG: Transaction added: $transaction');
```

### Use Flutter DevTools
```bash
flutter pub global activate devtools
devtools
```

### Hot Reload Tips
- Save file to trigger hot reload
- Works for most UI changes
- Doesn't work: Model changes, Provider constructors
- Use hot restart for full app restart

### Analyze Code
```bash
# Check for issues
flutter analyze

# Auto-fix some issues
dart fix --apply
```

## 📦 Adding Dependencies

### Add to pubspec.yaml
```yaml
dependencies:
  new_package: ^1.0.0
```

### Install
```bash
flutter pub get
```

### Import in Code
```dart
import 'package:new_package/new_package.dart';
```

## 🔄 Build & Deployment

### Debug Build
```bash
flutter run
```

### Release Build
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

### Profile Build (Performance Testing)
```bash
flutter run --profile
```

## 📊 Code Metrics

### File Statistics
| Component | Files | Lines | Largest File |
|-----------|-------|-------|--------------|
| Models | 4 | 315 | category.dart (89) |
| Providers | 3 | 325 | finance_provider (162) |
| Screens | 6 | 1,179 | dashboard_screen (275) |
| Widgets | 4 | 295 | charts.dart (113) |
| Theme | 1 | 300 | app_theme.dart |
| Utils | 2 | 127 | formatter_util (72) |
| Database | 1 | 165 | hive_database.dart |

### Complexity Analysis
- **Cyclomatic Complexity**: Low (average 3-4)
- **Nesting Depth**: Max 4 levels
- **Method Length**: Average 15-20 lines
- **Class Cohesion**: High

## 🎨 Styling Guide

### Typography
```dart
// Headings
Theme.of(context).textTheme.headlineLarge  // 32sp, bold
Theme.of(context).textTheme.headlineMedium // 24sp, bold

// Body text
Theme.of(context).textTheme.bodyLarge      // 16sp
Theme.of(context).textTheme.bodyMedium     // 14sp

// Labels
Theme.of(context).textTheme.labelSmall     // 12sp
```

### Spacing
```dart
const double paddingSmall = 8.0;    // Small gaps
const double paddingMedium = 16.0;  // Standard spacing
const double paddingLarge = 24.0;   // Large sections
```

### Colors
```dart
// Primary brand color
const Color primaryColor = Color(0xFF6366F1);

// Semantic colors
Colors.green  // Success/Income
Colors.red    // Danger/Expense
Colors.amber  // Warning
```

## 🔐 Security Practices

### Data Validation
- Always validate user input before saving
- Check for null/empty values
- Validate number ranges
- Sanitize text input

### Error Handling
```dart
try {
  await database.saveTransaction(transaction);
} catch (e) {
  print('Error: $e');
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text('Error: $e')),
  );
}
```

### Local Storage Security
- Hive stores data on device only
- No encryption by default (can be added)
- Data persists after uninstall (can be cleared manually)

## 📚 Resources

### Official Documentation
- [Flutter Docs](https://flutter.dev/docs)
- [Dart Language](https://dart.dev)
- [Hive Database](https://docs.hivedb.dev)
- [Provider Package](https://pub.dev/packages/provider)

### Learning Resources
- [Flutter by Example](https://flutterbyexample.com)
- [Dart Packages](https://pub.dev)
- [Flutter Codelabs](https://codelabs.developers.google.com)

### Performance
- [Flutter Performance](https://flutter.dev/docs/perf)
- [Dart Optimization](https://dart.dev/guides/performance)

## 🤝 Contributing Guidelines

### Code Style
- Follow Dart style guide
- Use `dart format` for consistency
- Run `flutter analyze` before committing

### Git Workflow
```bash
# Create feature branch
git checkout -b feature/new-feature

# Make changes
# Test locally
# Commit changes
git commit -m "feat: add new feature"

# Push and create PR
git push origin feature/new-feature
```

### Commit Messages
```
feat: add new feature
fix: fix bug description
docs: update documentation
refactor: reorganize code
test: add test cases
```

## ⚠️ Common Pitfalls

### Issue: Widgets not updating
**Cause**: Not calling `notifyListeners()`
**Fix**: Ensure provider calls `notifyListeners()` after state change

### Issue: Database not persisting
**Cause**: Not awaiting Hive operations
**Fix**: Always use `await` with database operations

### Issue: Memory leaks
**Cause**: Not disposing providers/listeners
**Fix**: Override `dispose()` in StatefulWidgets

### Issue: Slow performance
**Cause**: Rebuilding entire widget tree
**Fix**: Use `Consumer` or `Selector` for fine-grained updates

## 🚀 Optimization Tips

### Performance
1. Use `const` for constants widgets
2. Use `Consumer` instead of `Provider.of`
3. Avoid rebuilding entire tree
4. Lazy load expensive widgets

### Memory
1. Dispose resources in `dispose()`
2. Clear unused data
3. Use `WeakReference` for large objects
4. Profile with DevTools

### Battery
1. Minimize database queries
2. Batch operations
3. Avoid frequent rebuilds
4. Use efficient algorithms

## 📱 Device Testing

### Test Devices
```bash
# List available devices
flutter devices

# Run on specific device
flutter run -d device_id

# Create new emulator
flutter emulators --create --name android_test
```

### Test Scenarios
- Add transaction
- Set budget and exceed it
- Switch themes
- Navigate all screens
- Delete transactions

---

**MoneyMate Developer Guide v1.0** | Complete reference for developers
