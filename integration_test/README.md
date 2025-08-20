# Integration Tests

This directory contains end-to-end integration tests for the UI Challenge application.

## 📋 Test Coverage

### Booking Detail Tests (`booking_detail_test.dart`)

- ✅ Display booking details correctly
- ✅ Update service name field
- ✅ Update duration field
- ✅ Validate required fields
- ✅ Validate numeric input for duration
- ✅ Update location name field
- ✅ Update address field
- ✅ Open date picker dialog
- ✅ Persist changes after editing
- ✅ Handle responsive layout correctly

## 🚀 Running Tests

### Prerequisites

- Flutter SDK installed
- Platform-specific requirements:
  - **iOS**: Xcode and iOS Simulator
  - **Android**: Android Studio and Android Emulator
  - **macOS**: macOS development environment

### Using Makefile (Recommended)

The project provides convenient Makefile commands for running tests:

```bash
# Run on macOS (default)
make test-integration

# Run on iOS Simulator (iPhone 16 Pro Max)
make test-integration-ios-simulator

# Run on Android Emulator
make test-integration-android

# Run on macOS explicitly
make test-integration-macos
```

### Manual Command Line

If you prefer to run tests directly without Make:

```bash
# macOS
flutter test integration_test/app_test.dart -d macos

# iOS Simulator
flutter test integration_test/app_test.dart -d 'iPhone 16 Pro Max'

# Android Emulator
flutter drive \
  --driver=test_driver/integration_test.dart \
  --target=integration_test/app_test.dart \
  -d emulator
```

## 🔑 Test Keys

All testable widgets are identified using keys defined in `lib/core/constants/test_keys.dart`:

- `TestKeys.bookingDetailPage` - Main page widget
- `TestKeys.bookingDetailCard` - Booking details card
- `TestKeys.serviceNameField` - Service name input field
- `TestKeys.durationField` - Duration input field
- `TestKeys.datePickerButton` - Date/time picker button
- `TestKeys.locationNameField` - Location name input field
- `TestKeys.addressField` - Address input field
- And more...

## 🛠️ Test Utilities

### Test Data Generation

The tests use **faker** for generating random test data to ensure robust testing with varied inputs:

```dart
final faker = Faker();
final randomServiceName = faker.randomGenerator.element(['Massage', 'Therapy', ...]);
final randomDuration = faker.randomGenerator.integer(240, min: 30);
final randomLocation = faker.company.name();
final randomAddress = faker.address.streetAddress();
```

### Test Duration Formatter

A separate test utility (`utils/test_duration_formatter.dart`) validates duration formatting independently from production code, ensuring any formatting changes are caught by tests.

### Helper Functions

Common test patterns and utilities for:

- Waiting for widgets to appear
- Text input manipulation
- Screen size detection
- Scroll interactions
- Form validation checks
- Snackbar verification

## 📝 Writing New Tests

Example test structure:

```dart
testWidgets('should perform some action', (WidgetTester tester) async {
  // Start the app
  app.main();
  await tester.pumpAndSettle();

  // Find widgets using test keys
  final widget = find.byKey(TestKeys.someKey);
  expect(widget, findsOneWidget);

  // Perform actions
  await tester.tap(widget);
  await tester.pumpAndSettle();

  // Verify results
  expect(find.text('Expected Text'), findsOneWidget);
});
```

## 🐛 Troubleshooting

### Tests timing out

- Increase timeout in test configuration
- Ensure simulator/emulator is running
- Check that the app builds successfully

### Widget not found

- Use `tester.pumpAndSettle()` to wait for animations
- Check if widget is scrolled out of view
- Verify the correct test key is being used

### Platform-specific issues

- **iOS**: Ensure Xcode is properly configured
- **Android**: Check emulator has sufficient resources
- **Web**: Disable web security for testing if needed

## 📊 CI/CD Integration

## 🔗 Related Documentation

- [Flutter Integration Testing](https://docs.flutter.dev/testing/integration-tests)
- [Test Keys Documentation](../lib/core/constants/test_keys.dart)
- [Main README](../README.md)
