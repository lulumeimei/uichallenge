import 'package:intl/intl.dart';

extension CustomDurationConversation on int {
  // convert duration in minutes to hours and minutes
  // for example:
  // 120 minutes should return "2 hours"
  // 123 minutes should return "2 hours 3 minutes"
  // 60 minutes should return "60 minutes"
  // 61 minutes should return "1 hour 1 minute"
  String get formattedDurationFromMinutes {
    final hours = this ~/ 60;
    final minutes = this % 60;

    // If exactly 60 minutes, show as "60 minutes"
    if (this == 60) {
      return '60 minutes';
    }

    // If less than 1 hour, show in minutes only
    if (hours == 0) {
      return minutes == 1 ? '$minutes minute' : '$minutes minutes';
    }

    final hoursText = hours == 1 ? '$hours hour' : '$hours hours';

    if (minutes == 0) {
      return hoursText;
    }

    final minutesText = minutes == 1 ? '$minutes minute' : '$minutes minutes';
    return '$hoursText $minutesText';
  }
}

// datetime formatter
// convert DateTime to readable format
extension CustomDateTime on DateTime {
  // for example August 6, 2025 at 10:00 am
  String get formattedDateTime {
    return '${DateFormat('MMMM d').format(this)} at ${DateFormat('h:mm a').format(this).toLowerCase()}';
  }

  // for example Tuesday
  String get formattedDayOfWeek {
    return DateFormat('EEEE').format(this);
  }
}
