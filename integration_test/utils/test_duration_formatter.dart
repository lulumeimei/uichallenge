/// Test utility for formatting duration from minutes.
/// This is intentionally separate from the production code to ensure
/// that any changes to the production formatting will be caught by tests.
class TestDurationFormatter {
  static String formatDurationFromMinutes(int minutes) {
    final hours = minutes ~/ 60;
    final remainingMinutes = minutes % 60;

    // If exactly 60 minutes, show as "60 minutes"
    if (minutes == 60) {
      return '60 minutes';
    }

    // If less than 1 hour, show in minutes only
    if (hours == 0) {
      return remainingMinutes == 1 
          ? '$remainingMinutes minute' 
          : '$remainingMinutes minutes';
    }

    final hoursText = hours == 1 ? '$hours hour' : '$hours hours';

    if (remainingMinutes == 0) {
      return hoursText;
    }

    final minutesText = remainingMinutes == 1 
        ? '$remainingMinutes minute' 
        : '$remainingMinutes minutes';
    return '$hoursText $minutesText';
  }
}