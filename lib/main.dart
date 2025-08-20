// coverage:ignore-file
import 'dart:async';
import 'dart:developer';

import 'package:uichallenge/core/dependencies_injection/dependencies_injection.dart';
import 'package:uichallenge/core/theme/app_theme.dart';
import 'package:uichallenge/features/booking_detail/presentation/pages/booking_detail_page.dart';
import 'package:flutter/material.dart';

Future<void> main() async {
  await runZonedGuarded(
    () async {
      WidgetsFlutterBinding.ensureInitialized();
      await configureDependencies();
      runApp(const MyApp());
    },
    (error, stackTrace) {
      log('', error: error, stackTrace: stackTrace);
    },
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'UI Challenge',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      // update this to ThemeMode.system when you want to use system theme
      // TODO: dark theme is not implemented yet
      themeMode: ThemeMode.light,
      home: const BookingDetailPage(),
    );
  }
}
