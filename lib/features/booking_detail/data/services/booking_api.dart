import 'package:injectable/injectable.dart';

@lazySingleton
class FakeBookingApi {
  Future<Map<String, dynamic>> getBooking() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return {
      'serviceName': 'Total Back & Glutes Renewal',
      'durationMinutes': 60,
      'dateTime': DateTime.now().add(const Duration(days: 1)).toIso8601String(),
      'location': 'Majestic Vista Hotel',
      'address': '350 5th Ave, New York, NY 10118',
    };
  }

  Future<void> updateBooking(Map<String, dynamic> bookingData) async {
    await Future.delayed(const Duration(milliseconds: 300));
    // Pretend to succeed
  }
}
