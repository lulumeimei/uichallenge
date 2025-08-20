import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

class TestHelpers {
  /// Wait for a widget with the given key to appear
  static Future<void> waitForWidget(
    WidgetTester tester,
    Key key, {
    Duration timeout = const Duration(seconds: 5),
  }) async {
    final end = DateTime.now().add(timeout);
    
    while (DateTime.now().isBefore(end)) {
      await tester.pump(const Duration(milliseconds: 100));
      
      if (tester.any(find.byKey(key))) {
        return;
      }
    }
    
    throw Exception('Widget with key $key not found within timeout');
  }

  /// Wait for text to appear
  static Future<void> waitForText(
    WidgetTester tester,
    String text, {
    Duration timeout = const Duration(seconds: 5),
  }) async {
    final end = DateTime.now().add(timeout);
    
    while (DateTime.now().isBefore(end)) {
      await tester.pump(const Duration(milliseconds: 100));
      
      if (tester.any(find.text(text))) {
        return;
      }
    }
    
    throw Exception('Text "$text" not found within timeout');
  }

  /// Clear a text field and enter new text
  static Future<void> clearAndEnterText(
    WidgetTester tester,
    Finder finder,
    String text,
  ) async {
    await tester.tap(finder);
    await tester.pumpAndSettle();
    
    // Triple tap to select all text
    await tester.tap(finder);
    await tester.tap(finder);
    await tester.tap(finder);
    await tester.pumpAndSettle();
    
    await tester.enterText(finder, text);
    await tester.pumpAndSettle();
  }

  /// Check if running on mobile screen size
  static bool isMobileScreen(WidgetTester tester) {
    final size = tester.view.physicalSize / tester.view.devicePixelRatio;
    return size.width < 600;
  }

  /// Check if running on tablet screen size
  static bool isTabletScreen(WidgetTester tester) {
    final size = tester.view.physicalSize / tester.view.devicePixelRatio;
    return size.width >= 600 && size.width < 1200;
  }

  /// Check if running on desktop screen size
  static bool isDesktopScreen(WidgetTester tester) {
    final size = tester.view.physicalSize / tester.view.devicePixelRatio;
    return size.width >= 1200;
  }

  /// Set custom screen size for testing different breakpoints
  static void setScreenSize(WidgetTester tester, Size size) {
    tester.view.physicalSize = size * tester.view.devicePixelRatio;
    tester.view.devicePixelRatio = tester.view.devicePixelRatio;
  }

  /// Reset screen size to default
  static void resetScreenSize(WidgetTester tester) {
    tester.view.resetPhysicalSize();
    tester.view.resetDevicePixelRatio();
  }

  /// Scroll until a widget is visible
  static Future<void> scrollUntilVisible(
    WidgetTester tester,
    Finder finder, {
    Finder? scrollable,
    double delta = -100,
    int maxScrolls = 20,
  }) async {
    scrollable ??= find.byType(Scrollable).first;
    
    int scrollCount = 0;
    while (!tester.any(finder) && scrollCount < maxScrolls) {
      await tester.drag(scrollable, Offset(0, delta));
      await tester.pumpAndSettle();
      scrollCount++;
    }
    
    if (!tester.any(finder)) {
      throw Exception('Widget not found after $maxScrolls scrolls');
    }
  }

  /// Verify form validation error
  static void expectValidationError(
    WidgetTester tester,
    String errorText,
  ) {
    expect(
      find.text(errorText),
      findsOneWidget,
      reason: 'Expected validation error: $errorText',
    );
  }

  /// Verify snackbar message
  static void expectSnackbar(
    WidgetTester tester,
    String message,
  ) {
    expect(
      find.descendant(
        of: find.byType(SnackBar),
        matching: find.text(message),
      ),
      findsOneWidget,
      reason: 'Expected snackbar with message: $message',
    );
  }

  /// Take a screenshot for debugging
  static Future<void> takeScreenshot(
    WidgetTester tester,
    String name,
  ) async {
    // This is a placeholder - actual implementation would depend on
    // the test environment and CI/CD setup
    debugPrint('Screenshot would be taken here: $name');
  }
}