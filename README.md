# UI Challenge

A Flutter application demonstrating clean architecture, state management, and responsive UI design for a booking detail management system.

## 🎨 Features

- **Responsive Design**: Adaptive layout for mobile, tablet, and desktop screens with dedicated responsive utilities
- **State Management**: BLoC/Cubit pattern with Hydrated storage for persistence
- **Clean Architecture**: Domain-driven design with clear separation of concerns
- **Modern UI**: Material 3 design with custom theming and Google Fonts (Lato)
- **Data Persistence**: Local storage using Hive database
- **Code Generation**: Automated code generation with build_runner
- **Reusable Components**: Custom widgets library including cards, tiles, gaps, and responsive layouts
- **Smart Utilities**: Date/time formatting extensions and centralized constants management
- **Integration Testing**: Comprehensive test suite with faker for dynamic test data
- **Test Keys**: Organized test keys for reliable widget testing

## 🏗️ Architecture

The project follows Clean Architecture principles with the following structure:

```
lib/
├── core/
│   ├── constants/               # App constants
│   │   ├── app_assets.dart     # Asset paths management
│   │   └── app_padding.dart    # Padding constants
│   ├── dependencies_injection/  # Dependency injection setup
│   └── theme/                   # App theming and styling
│       ├── app_colors.dart      # Color palette
│       ├── app_text_styles.dart # Typography
│       └── app_theme.dart       # Theme configuration
├── features/
│   └── booking_detail/
│       ├── data/                # Data layer
│       │   ├── datasources/     # Local and remote data sources
│       │   ├── models/          # Data models
│       │   └── repositories/    # Repository implementations
│       ├── domain/              # Domain layer
│       │   ├── entities/        # Business entities
│       │   ├── repositories/    # Repository contracts
│       │   └── usecases/        # Business logic
│       └── presentation/        # Presentation layer
│           ├── cubit/           # State management
│           ├── pages/           # Screen widgets
│           └── widgets/         # Reusable UI components
├── shared/                      # Shared components
│   └── widgets/                 # Reusable widgets
│       ├── ui_card.dart   # Custom card component
│       ├── ui_tile.dart   # Custom list tile
│       ├── gap.dart            # Spacing utilities
│       └── responsive_layout.dart # Responsive layout helpers
├── utils/                       # Utility functions
│   └── date_time_util.dart     # Date/time formatting extensions
└── hive/                        # Hive database configuration
```

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (3.0.0 or higher)
- Dart SDK (3.0.0 or higher)
- Make (optional, for using Makefile commands)

### Installation

1. Install dependencies and generate code:

**Using Make (recommended):**

```bash
make gen
```

**Or manually:**

```bash
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs
```

2. Run the application:

```bash
flutter run
```

### Available Platforms

- ✅ iOS
- ✅ Android
- ✅ macOS
- ✅ Web
- ☑️ Windows (Not tested)
- ☑️ Linux (Not tested)

## 🛠️ Development

### Code Generation

The project uses various code generators. After modifying models, run:

```bash
make gen
```

This will generate:

- Freezed models (`.freezed.dart`)
- JSON serialization (`.g.dart`)
- Hive adapters
- Injectable dependencies

### Makefile Commands

**Code Generation & Maintenance:**

- `make gen` - Run code generation and apply fixes
- `make clean` - Clean build artifacts
- `make analyze` - Run static analysis
- `make fix-lints` - Apply dart fixes

**Testing:**

- `make test-integration` - Run integration tests (default: macOS)
- `make test-integration-ios-simulator` - Run integration tests on iOS Simulator
- `make test-integration-android` - Run integration tests on Android Emulator
- `make test-integration-macos` - Run integration tests on macOS

**Building:**

- `make build-apk` - Build Android APK
- `make build-ios` - Build iOS app
- `make build-macos` - Build macOS app
- `make build-web` - Build web app

### State Management

The app uses **BLoC/Cubit** pattern with **HydratedBloc** for automatic state persistence:

```dart
class BookingDetailCubit extends HydratedCubit<BookingDetailState> {
  // State is automatically saved and restored
}
```

**State Types:**

- `BookingDetailInitial` - Initial state
- `BookingDetailLoading` - Loading state
- `BookingDetailLoaded` - Data loaded from API/storage
- `BookingDetailUpdated` - Data updated by user (triggers snackbar on mobile)
- `BookingDetailError` - Error state

### Responsive Design

The app includes a comprehensive responsive system:

```dart
// Using ResponsiveLayout widget
ResponsiveLayout(
  mobile: MobileWidget(),
  tablet: TabletWidget(),
  desktop: DesktopWidget(),
)

// Using context extensions
if (context.isMobile) {
  // Mobile-specific logic
}

// Responsive values
final padding = context.responsive(
  mobile: 16,
  tablet: 24,
  desktop: 32,
);
```

### Reusable Components

**UICard**: Customizable card with shadow and border

```dart
UICard(
  padding: AppPadding.card,
  child: YourContent(),
)
```

**UITile**: List tile with icon and text

```dart
UITile(
  iconPath: AppAssets.personIcon,
  title: 'Title',
  subtitle: 'Subtitle',
)
```

**Gap**: Consistent spacing utilities

```dart
Column(
  children: [
    Widget1(),
    const Gap.large(), // 24px gap
    Widget2(),
  ],
)
```

## 🎨 Theming

The app features a custom lavender/purple theme with:

- Primary Color: `#9692CE` (Lavender purple)
- Material 3 design system
- Google Fonts (Lato)
- Light and dark theme support

Theme configuration is centralized in `lib/core/theme/`:

- `app_colors.dart` - Color palette
- `app_text_styles.dart` - Typography styles
- `app_theme.dart` - Complete theme configuration

## 📦 Dependencies

### Core Dependencies

- `flutter_bloc` - State management
- `hydrated_bloc` - Persistent state
- `freezed` - Immutable models
- `injectable` - Dependency injection
- `get_it` - Service locator
- `hive` - Local database
- `google_fonts` - Typography

### Dev Dependencies

- `build_runner` - Code generation
- `freezed` - Code generation for models
- `json_serializable` - JSON serialization
- `injectable_generator` - DI code generation
- `hive_generator` - Hive adapters
- `faker` - Test data generation
- `integration_test` - Integration testing framework

## 🧪 Testing

### Unit tests & coverage (Makefile preferred)

Prerequisites:

- lcov (macOS): `brew install lcov`

Preferred workflow:

1. Run unit tests and generate filtered LCOV (overwrites `coverage/lcov.info`):
   ```bash
   make test-coverage
   ```
2. Generate HTML from the filtered LCOV:
   ```bash
   make coverage-html
   ```
3. Open `coverage/html/index.html` in your browser.

Manual (without Make):

1. Run tests and produce raw LCOV at `coverage/lcov.info`:
   ```bash
   flutter test --coverage
   ```
2. Filter LCOV (removes generated files and non-actionable code) and replace original:
   ```bash
   lcov --remove coverage/lcov.info \
     'lib/l10n/*' \
     'lib/core/routes/*' \
     'lib/core/network/*' \
     'lib/core/dependencies_injection/*' \
     'lib/shared/widgets/*' \
     'lib/features/*/presentation/pages/*' \
     'lib/features/*/presentation/widgets/*' \
     '**/*_remote_data_source.dart' \
     '**/*.g.dart' \
     '**/*.freezed.dart' \
     '**/*.config.dart' \
     '**/*.gr.dart' \
     -o coverage/lcov.tmp.info --ignore-errors unused
   mv coverage/lcov.tmp.info coverage/lcov.info
   ```
3. Generate HTML report (from the filtered LCOV):
   ```bash
   genhtml coverage/lcov.info -o coverage/html
   ```

### Integration Tests

The project includes comprehensive integration tests with:

- Dynamic test data generation using `faker`
- Separate test utilities for validation
- Test keys for reliable widget finding
- Support for multiple platforms

Run integration tests:

```bash
# Default (macOS)
make test-integration

# Specific platforms
make test-integration-ios-simulator  # iOS Simulator (iPhone 16 Pro Max)
make test-integration-android        # Android Emulator
make test-integration-macos         # macOS desktop
```

**Test Coverage:**

- ✅ Booking detail display
- ✅ Form field updates with random data
- ✅ Field validation
- ✅ Date picker interaction
- ✅ State persistence
- ✅ Responsive layout testing
- ✅ Snackbar notifications (mobile only)

## 📱 Features Implemented

- ✅ Booking detail display with custom card design
- ✅ Form editing with real-time updates
- ✅ Date and time picker with custom formatting
- ✅ Responsive layout (mobile/tablet/desktop) with breakpoints
- ✅ State persistence using HydratedBloc
- ✅ Auto-save functionality with debouncing
- ✅ Clean architecture with domain-driven design
- ✅ Dependency injection using GetIt & Injectable
- ✅ Custom theming with Material 3 and Google Fonts
- ✅ Reusable component library (UICard, UITile, Gap)
- ✅ Responsive utilities and layout helpers
- ✅ Centralized constants management (assets, padding, test keys)
- ✅ Custom date/time formatting extensions
- ✅ Smart duration formatting (hours and minutes)
- ✅ Separate state for updates vs initial load (no startup snackbar)
- ✅ Comprehensive integration tests with faker
- ✅ Makefile for streamlined development workflow

## 📄 License

This project is created for the UI Challenge.

## 👨‍💻 Author

Choon Yap Pui

---

Built with ❤️ using Flutter
