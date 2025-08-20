import 'package:uichallenge/core/constants/test_keys.dart';
import 'package:uichallenge/core/dependencies_injection/dependencies_injection.dart';
import 'package:uichallenge/core/dependencies_injection/dependencies_injection.config.dart';
import 'package:uichallenge/core/theme/app_theme.dart';
import 'package:uichallenge/features/booking_detail/data/models/booking_detail_model.dart';
import 'package:uichallenge/features/booking_detail/presentation/pages/booking_detail_page.dart';
import 'package:uichallenge/hive/hive_adapters.dart';
import 'package:uichallenge/shared/widgets/ui_tile.dart';
import 'package:faker/faker.dart';
import 'package:flutter/foundation.dart';

import 'utils/test_duration_formatter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:hive_ce/hive.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:integration_test/integration_test.dart';
import 'package:path_provider/path_provider.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  late Widget testApp;
  late Box<BookingDetailModel> bookingBox;
  bool isInitialized = false;
  final faker = Faker();

  setUpAll(() async {
    if (!isInitialized) {
      // Initialize Hive only once
      if (!kIsWeb) {
        final tempDir = await getTemporaryDirectory();
        final testPath =
            '${tempDir.path}/test_hive_${DateTime.now().millisecondsSinceEpoch}';
        Hive.init(testPath);
      }

      // Register adapters only if not already registered
      if (!Hive.isAdapterRegistered(0)) {
        Hive.registerAdapter(BookingDetailModelAdapter());
      }

      // Open the box once for all tests
      bookingBox = await Hive.openBox<BookingDetailModel>('booking_test_box');

      // Initialize HydratedStorage once
      if (kIsWeb) {
        HydratedBloc.storage = await HydratedStorage.build(
          storageDirectory: HydratedStorageDirectory.web,
        );
      } else {
        HydratedBloc.storage = await HydratedStorage.build(
          storageDirectory: HydratedStorageDirectory(
            (await getTemporaryDirectory()).path,
          ),
        );
      }

      isInitialized = true;
    }
  });

  setUp(() async {
    // Clear the box contents for each test
    // await bookingBox.clear(); // uncomment this to clear the box for each test

    // Clean up GetIt
    await GetIt.instance.reset();

    // Register the existing box with GetIt
    GetIt.instance.registerSingleton<Box<BookingDetailModel>>(bookingBox);

    // Initialize other dependencies without reinitializing Hive
    getIt.init();

    // Create the test app widget
    testApp = MaterialApp(
      title: 'UI Challenge Test',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.light,
      home: const BookingDetailPage(),
    );
  });

  tearDown(() async {
    // Just reset GetIt, don't close the box
    await GetIt.instance.reset();
  });

  tearDownAll(() async {
    // Final cleanup - close the box and Hive
    await bookingBox.close();
    await Hive.close();
  });

  group('Booking Detail Integration Tests', () {
    testWidgets('should display booking details correctly', (
      WidgetTester tester,
    ) async {
      // Start the app
      await tester.pumpWidget(testApp);
      await tester.pumpAndSettle();

      // Verify the page is loaded
      expect(find.byKey(TestKeys.bookingDetailScaffold), findsOneWidget);
      expect(find.text('Booking Details'), findsOneWidget);

      // Wait for API data to load
      await tester.pumpAndSettle(const Duration(seconds: 3));

      // Verify the booking detail card is displayed
      expect(find.byKey(TestKeys.bookingDetailCard), findsOneWidget);

      // Verify the service name tile is displayed
      expect(find.byKey(TestKeys.serviceNameText), findsOneWidget);

      // Verify the date/time tile is displayed
      expect(find.byKey(TestKeys.dateTimeText), findsOneWidget);

      // Verify the location tile is displayed
      expect(find.byKey(TestKeys.locationText), findsOneWidget);

      // Verify the form is displayed
      expect(find.byKey(TestKeys.bookingDetailForm), findsOneWidget);
    });

    testWidgets('should update service name field', (
      WidgetTester tester,
    ) async {
      // Generate random service name
      final services = [
        'Deep Tissue Massage',
        'Swedish Massage',
        'Hot Stone Therapy',
        'Aromatherapy Session',
        'Reflexology Treatment',
        'Thai Massage',
        'Shiatsu Therapy',
      ];
      final randomServiceName = services[faker.randomGenerator.integer(services.length)];

      // Start the app
      await tester.pumpWidget(testApp);
      await tester.pumpAndSettle();

      // Wait for API data to load
      await tester.pumpAndSettle(const Duration(seconds: 3));

      // Find the service name field
      final serviceNameField = find.byKey(TestKeys.serviceNameField);
      expect(serviceNameField, findsOneWidget);

      // Clear and enter new text
      await tester.tap(serviceNameField);
      await tester.pumpAndSettle();

      // Select all text and replace with random service name
      await tester.enterText(serviceNameField, randomServiceName);
      await tester.pumpAndSettle();

      // Verify the text was entered in the form field
      final serviceNameFieldText = find.descendant(
        of: find.byKey(TestKeys.serviceNameField),
        matching: find.text(randomServiceName),
      );
      expect(serviceNameFieldText, findsOneWidget);

      // Wait for auto-save and card update
      await tester.pumpAndSettle(const Duration(milliseconds: 800));

      // Verify the text appears in the card using the service name text key
      final serviceNameInCard = find.byKey(TestKeys.serviceNameText);
      expect(serviceNameInCard, findsOneWidget);

      // Verify the actual text content in the UITile
      final serviceNameTile = tester.widget<UITile>(serviceNameInCard);
      expect(serviceNameTile.title, randomServiceName);

      // On mobile, verify snackbar appears
      final size = tester.view.physicalSize / tester.view.devicePixelRatio;
      if (size.width < 600) {
        expect(find.text('Booking details saved'), findsOneWidget);
      }
    });

    testWidgets('should update duration field', (WidgetTester tester) async {
      // Generate random duration between 30 and 180 minutes
      final randomDuration = faker.randomGenerator.integer(150, min: 30).toString();

      // Start the app
      await tester.pumpWidget(testApp);
      await tester.pumpAndSettle();

      // Wait for API data to load
      await tester.pumpAndSettle(const Duration(seconds: 3));

      // Find the duration field
      final durationField = find.byKey(TestKeys.durationField);
      expect(durationField, findsOneWidget);

      // Clear and enter new duration
      await tester.tap(durationField);
      await tester.pumpAndSettle();

      // Select all and replace with random duration
      await tester.enterText(durationField, randomDuration);
      await tester.pumpAndSettle();

      // Verify the text was entered
      expect(find.text(randomDuration), findsAtLeastNWidgets(1));

      // Wait for auto-save
      await tester.pumpAndSettle(const Duration(milliseconds: 600));
    });

    testWidgets('should validate required fields', (WidgetTester tester) async {
      // Start the app
      await tester.pumpWidget(testApp);
      await tester.pumpAndSettle();

      // Wait for API data to load
      await tester.pumpAndSettle(const Duration(seconds: 3));

      // Clear service name field
      final serviceNameField = find.byKey(TestKeys.serviceNameField);
      await tester.tap(serviceNameField);
      await tester.pumpAndSettle();
      await tester.enterText(serviceNameField, '');
      await tester.pumpAndSettle();

      // Verify validation error appears
      expect(find.text('Required'), findsOneWidget);
    });

    testWidgets('should validate duration field for numbers only', (
      WidgetTester tester,
    ) async {
      // Start the app
      await tester.pumpWidget(testApp);
      await tester.pumpAndSettle();

      // Wait for API data to load
      await tester.pumpAndSettle(const Duration(seconds: 3));

      // Try to enter invalid duration (letters)
      final durationField = find.byKey(TestKeys.durationField);
      await tester.tap(durationField);
      await tester.pumpAndSettle();
      await tester.enterText(durationField, 'abc');
      await tester.pumpAndSettle();

      // Since the input formatter blocks non-digits, the field should be empty
      // The field won't contain 'abc' because non-digits are filtered out
      expect(find.text('abc'), findsNothing);
      
      // Now test with empty field to trigger validation
      await tester.enterText(durationField, '');
      await tester.pumpAndSettle();
      
      // Verify validation error appears for empty field
      expect(find.text('Required'), findsOneWidget);
      
      // Test with zero value
      await tester.enterText(durationField, '0');
      await tester.pumpAndSettle();
      
      // Verify validation error appears for invalid number
      expect(find.text('Enter a valid number'), findsOneWidget);
    });

    testWidgets('should update location name field', (
      WidgetTester tester,
    ) async {
      // Start the app
      await tester.pumpWidget(testApp);
      await tester.pumpAndSettle();

      // Wait for API data to load
      await tester.pumpAndSettle(const Duration(seconds: 3));

      // Find the location name field
      final locationField = find.byKey(TestKeys.locationNameField);
      expect(locationField, findsOneWidget);

      // Scroll to make sure field is visible
      await tester.ensureVisible(locationField);
      await tester.pumpAndSettle();

      // Generate random location name
      final randomLocationName = faker.company.name();

      // Clear and enter new text
      await tester.tap(locationField);
      await tester.pumpAndSettle();
      await tester.enterText(locationField, randomLocationName);
      await tester.pumpAndSettle();

      // Verify the text was entered
      expect(find.text(randomLocationName), findsAtLeastNWidgets(1));

      // Wait for auto-save
      await tester.pumpAndSettle(const Duration(milliseconds: 600));
    });

    testWidgets('should update address field', (WidgetTester tester) async {
      // Start the app
      await tester.pumpWidget(testApp);
      await tester.pumpAndSettle();

      // Wait for API data to load
      await tester.pumpAndSettle(const Duration(seconds: 3));

      // Find the address field
      final addressField = find.byKey(TestKeys.addressField);
      expect(addressField, findsOneWidget);

      // Scroll to make sure field is visible
      await tester.ensureVisible(addressField);
      await tester.pumpAndSettle();

      // Generate random address
      final randomAddress = faker.address.streetAddress();

      // Clear and enter new text
      await tester.tap(addressField);
      await tester.pumpAndSettle();
      await tester.enterText(addressField, randomAddress);
      await tester.pumpAndSettle();

      // Verify the text was entered
      expect(find.text(randomAddress), findsAtLeastNWidgets(1));

      // Wait for auto-save
      await tester.pumpAndSettle(const Duration(milliseconds: 600));
    });

    testWidgets('should open date picker when tapping date field', (
      WidgetTester tester,
    ) async {
      // Start the app
      await tester.pumpWidget(testApp);
      await tester.pumpAndSettle();

      // Wait for API data to load
      await tester.pumpAndSettle(const Duration(seconds: 3));

      // Find and tap the date picker button
      final datePickerButton = find.byKey(TestKeys.datePickerButton);
      expect(datePickerButton, findsOneWidget);

      await tester.tap(datePickerButton);
      await tester.pumpAndSettle();

      // Verify date picker dialog appears
      expect(find.byType(DatePickerDialog), findsOneWidget);

      // Cancel the dialog
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
    });

    testWidgets('should persist changes after editing', (
      WidgetTester tester,
    ) async {
      // Start the app
      await tester.pumpWidget(testApp);
      await tester.pumpAndSettle();

      // Wait for API data to load
      await tester.pumpAndSettle(const Duration(seconds: 3));

      // Generate random test data
      final randomServiceName = faker.randomGenerator.element([
        'Hot Stone Massage',
        'Prenatal Massage',
        'Sports Massage',
        'Couples Massage',
      ]);
      final randomDurationMinutes = faker.randomGenerator.integer(240, min: 30);
      final randomDurationString = randomDurationMinutes.toString();
      
      // Use the test utility to get expected formatted duration
      // This ensures any changes to production formatting will be caught
      final expectedDurationFormat = TestDurationFormatter.formatDurationFromMinutes(randomDurationMinutes);

      // Update service name
      final serviceNameField = find.byKey(TestKeys.serviceNameField);
      await tester.tap(serviceNameField);
      await tester.pumpAndSettle();
      await tester.enterText(serviceNameField, randomServiceName);
      await tester.pumpAndSettle(const Duration(milliseconds: 600));

      // Update duration
      final durationField = find.byKey(TestKeys.durationField);
      await tester.tap(durationField);
      await tester.pumpAndSettle();
      await tester.enterText(durationField, randomDurationString);
      await tester.pumpAndSettle(const Duration(milliseconds: 600));

      // Verify service name and duration are displayed in the card
      final serviceNameInCard = find.byKey(TestKeys.serviceNameText);
      expect(serviceNameInCard, findsOneWidget);
      final serviceNameTile = tester.widget<UITile>(serviceNameInCard);
      expect(serviceNameTile.title, randomServiceName);
      expect(
        serviceNameTile.subtitle,
        expectedDurationFormat,
      ); // Duration is displayed as subtitle with proper formatting
    });

    testWidgets('should handle responsive layout correctly', (
      WidgetTester tester,
    ) async {
      // Start the app
      await tester.pumpWidget(testApp);
      await tester.pumpAndSettle();

      // Wait for API data to load
      await tester.pumpAndSettle(const Duration(seconds: 3));

      // Get screen size
      final size = tester.view.physicalSize / tester.view.devicePixelRatio;

      // Verify layout based on screen size
      if (size.width < 600) {
        // Mobile layout - components should be in a column
        expect(find.byType(SingleChildScrollView), findsOneWidget);
      } else {
        // Tablet/Desktop layout - components should be in a row
        expect(find.byType(Row), findsAtLeastNWidgets(1));
      }

      // Verify all key components are present regardless of layout
      expect(find.byKey(TestKeys.bookingDetailCard), findsOneWidget);
      expect(find.byKey(TestKeys.bookingDetailForm), findsOneWidget);
    });
  });
}
