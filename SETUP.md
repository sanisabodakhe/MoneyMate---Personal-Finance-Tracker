# MoneyMate - Quick Setup Guide

## 🚀 Quick Start (5 Minutes)

### 1. Install Flutter
```bash
# Download Flutter SDK from https://flutter.dev/docs/get-started/install
# Add Flutter to PATH
flutter --version
```

### 2. Clone/Navigate to Project
```bash
cd moneymate
```

### 3. Get Dependencies
```bash
flutter pub get
```

### 4. Run the App
```bash
# For Android emulator
flutter run

# For specific device
flutter run -d <device_id>

# For release build
flutter run --release
```

## 📱 Platform-Specific Setup

### Android
```bash
# Install Android SDK (API 21+)
# Create/start Android emulator
emulator @Pixel_4_API_30  # or your emulator name

# Run on emulator
flutter run
```

### iOS
```bash
# Install Xcode
xcode-select --install

# Open iOS project
open ios/Runner.xcworkspace

# Run on simulator
flutter run
```

### Windows
```bash
# Enable Desktop Support
flutter config --enable-windows-desktop

# Create Visual Studio project
flutter run -d windows
```

### Web
```bash
# Enable Web
flutter config --enable-web

# Run on Chrome
flutter run -d chrome
```

## ✅ Verify Installation

```bash
# Check Flutter health
flutter doctor

# All checks should pass (except optionals you don't need)
# Key requirements:
# ✓ Flutter SDK location
# ✓ Android SDK (for Android)
# ✓ Xcode (for iOS)
```

## 📦 Project Dependencies

Main packages installed:
- **provider**: State management
- **hive**: Local database
- **fl_chart**: Charts and graphs
- **intl**: Date/time formatting
- **uuid**: Unique identifiers

Auto-installed with `flutter pub get`

## 🎯 First Run Tips

1. **App loads Dashboard** by default
2. **No data initially** - start by adding transactions
3. **Categories are predefined** - can't create custom ones yet
4. **Data persists** - transactions saved locally
5. **Dark mode available** in Settings

## 🛠️ Common Commands

```bash
# Clean build
flutter clean
flutter pub get

# Run tests
flutter test

# Build APK (Android)
flutter build apk --release

# Build iOS
flutter build ios --release

# Build Windows
flutter build windows --release

# Build Web
flutter build web --release

# Check code quality
flutter analyze

# Format code
dart format lib/
```

## 🐛 Troubleshooting

### "flutter: command not found"
- Add Flutter to PATH
- Restart terminal
- Run `flutter doctor`

### Build errors
```bash
flutter clean
flutter pub get
flutter pub upgrade
flutter run
```

### Database not initializing
- Uninstall app
- Clear all data
- Reinstall
- Hive recreates database on first run

### Performance issues
- Use `flutter run --release` for testing
- Close other apps
- Restart device

## 📚 Learn More

- Flutter Docs: https://flutter.dev/docs
- Dart Language: https://dart.dev
- Hive Database: https://docs.hivedb.dev
- Provider Package: https://pub.dev/packages/provider

## 🎨 Customization Quick Tips

### Change App Colors
`lib/theme/app_theme.dart` - Update `primaryColor`

### Add New Categories
`lib/models/category.dart` - Add to list

### Modify Theme
`lib/theme/app_theme.dart` - Edit `lightTheme()` or `darkTheme()`

### Change App Name
1. Android: `android/app/build.gradle`
2. iOS: `ios/Runner/Info.plist`
3. Web: `web/index.html`

## 🚢 Deployment

### Android (Google Play)
```bash
flutter build appbundle --release
# Upload to Google Play Console
```

### iOS (App Store)
```bash
flutter build ios --release
# Use Xcode to upload to App Store
```

### Windows (Store/Direct)
```bash
flutter build windows --release
# Distribute executable from build/windows/runner/Release/
```

## 📊 File Organization

```
moneymate/
├── lib/              # Source code
├── test/             # Tests
├── android/          # Android specific
├── ios/              # iOS specific
├── windows/          # Windows specific
├── web/              # Web specific
├── pubspec.yaml      # Dependencies
├── README.md         # Full documentation
└── SETUP.md          # This file
```

## ⚙️ System Requirements

**Minimum:**
- 2GB RAM
- 5GB disk space
- Flutter SDK 3.11.5+
- Dart 3.11.5+

**Recommended:**
- 8GB RAM
- 20GB disk space
- Latest Flutter/Dart
- Android SDK API 30+

## 📝 Development Workflow

1. Make changes to code
2. Save file (auto-reload on save)
3. See changes in app via hot reload
4. Test functionality
5. Commit changes

## 🎓 Learning Path

1. **Basics**: Run app, explore UI
2. **Add Transaction**: Create sample data
3. **Set Budget**: Create spending limits
4. **View Charts**: Check visualizations
5. **Customize**: Modify colors/categories
6. **Extend**: Add new features

## 🤝 Contributing Ideas

Want to improve MoneyMate?
- Add recurring transactions
- Implement data export
- Add more charts
- Create custom categories
- Add cloud sync

## 📞 Support Resources

- Flutter Community: https://flutter.dev/community
- Stack Overflow: `[flutter]` tag
- GitHub Issues: Check for solutions
- Official Docs: https://flutter.dev/docs

---

**Ready to build?** Start with:
```bash
cd moneymate
flutter run
```

**Happy coding! 🎉**
