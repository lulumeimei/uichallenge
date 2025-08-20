import 'package:uichallenge/features/booking_detail/data/services/booking_api.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('FakeBookingApi', () {
    test('getBooking returns expected data with ISO dateTime', () async {
      final api = FakeBookingApi();

      final result = await api.getBooking();

      expect(result, isA<Map<String, dynamic>>());
      expect(
        result.keys.toSet(),
        containsAll(<String>{
          'serviceName',
          'durationMinutes',
          'dateTime',
          'location',
          'address',
        }),
      );

      expect(result['serviceName'], isA<String>());
      expect(result['durationMinutes'], isA<int>());
      expect(result['location'], isA<String>());
      expect(result['address'], isA<String>());

      final iso = result['dateTime'];
      expect(iso, isA<String>());
      final parsed = DateTime.parse(iso as String);
      expect(parsed.isAfter(DateTime.now()), isTrue);
    });

    test('updateBooking completes successfully', () async {
      final api = FakeBookingApi();
      await api.updateBooking({
        'serviceName': 'Service',
        'durationMinutes': 60,
        'dateTime': DateTime.now().toIso8601String(),
        'location': 'Loc',
        'address': 'Addr',
      });
    });
  });
}
