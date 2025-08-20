import 'package:flutter_test/flutter_test.dart';
import 'package:uichallenge/utils/date_time_util.dart';

void main() {
  group('formattedDurationFromMinutes', () {
    test('returns "60 minutes" for exactly 60', () {
      expect(60.formattedDurationFromMinutes, '60 minutes');
    });

    test('returns minutes only below 60 with correct pluralization', () {
      expect(1.formattedDurationFromMinutes, '1 minute');
      expect(0.formattedDurationFromMinutes, '0 minutes');
      expect(59.formattedDurationFromMinutes, '59 minutes');
    });

    test('returns hours only when minutes are zero (>= 120)', () {
      expect(120.formattedDurationFromMinutes, '2 hours');
      expect(180.formattedDurationFromMinutes, '3 hours');
    });

    test('returns hours and minutes with correct pluralization', () {
      expect(61.formattedDurationFromMinutes, '1 hour 1 minute');
      expect(62.formattedDurationFromMinutes, '1 hour 2 minutes');
      expect(121.formattedDurationFromMinutes, '2 hours 1 minute');
      expect(135.formattedDurationFromMinutes, '2 hours 15 minutes');
    });
  });

  group('CustomDateTime formatting', () {
    test('formattedDateTime returns expected string (AM)', () {
      final dt = DateTime(2025, 8, 6, 10, 0); // August 6 at 10:00 am
      expect(dt.formattedDateTime, 'August 6 at 10:00 am');
    });

    test('formattedDateTime returns expected string (PM)', () {
      final dt = DateTime(2025, 8, 6, 15, 4); // August 6 at 3:04 pm
      expect(dt.formattedDateTime, 'August 6 at 3:04 pm');
    });

    test('formattedDayOfWeek returns correct weekday', () {
      final dt = DateTime(2024, 1, 1, 12); // Tuesday? 2024-01-01 is Monday
      expect(dt.formattedDayOfWeek, 'Monday');
    });
  });
}
