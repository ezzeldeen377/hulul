import 'package:hulul/core/common/models/work_interval.dart';
import 'package:intl/intl.dart';

class DateHelper {
 static  DateTime getFirstDayOfWeek(DateTime date) {
  // If Sunday (weekday == 7), subtract 0 → it's the start of the week
  // Else subtract weekday to go back to Sunday
  final daysToSubtract = date.weekday % 7;
  return date.subtract(Duration(days: daysToSubtract));
}

static DateTime getLastDayOfWeek(DateTime date) {
   final  firstDay = getFirstDayOfWeek(date);
  return firstDay.add(const Duration(days: 6)); // Saturday
}
static List<WorkInterval> generateTimeIntervals(String start, String end) {
    // Parse start and end times
    final startTime = DateFormat('HH:mm').parse(start);
    final endTime = DateFormat('HH:mm').parse(end);

    final intervals = <WorkInterval>[];
    var currentTime = startTime;

    // Generate intervals until we reach or exceed end time
    while (currentTime.isBefore(endTime) ||
        currentTime.isAtSameMomentAs(endTime)) {
      // Calculate interval end time (current + 2 hours)
      final intervalEnd = currentTime.add(const Duration(hours: 2));

      // Create work interval
      intervals.add(
        WorkInterval(
          start: currentTime,
          end: intervalEnd.isAfter(endTime) ? endTime : intervalEnd,
        ),
      );

      // Add 2 hours for next iteration
      currentTime = intervalEnd;

      // Break if we exceed end time
      if (currentTime.isAfter(endTime)) break;
    }

    return intervals;
  }
}