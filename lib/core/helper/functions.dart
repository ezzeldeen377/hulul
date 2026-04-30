import 'package:hulul/features/orders/data/models/tasks_response.dart';
import 'package:intl/intl.dart';

List<TaskItem> sortTasksByDateTime(List<TaskItem> tasks) {
  tasks.sort((a, b) {
    // Compare by startDate descending
    final dateCompare = b.startDate!.compareTo(a.startDate!);
    if (dateCompare != 0) return dateCompare;

    // If same date, compare by startTime descending
    final timeFormat = DateFormat('hh:mm a');
    final timeA = timeFormat.parse(a.startTime!);
    final timeB = timeFormat.parse(b.startTime!);
    return timeB.compareTo(timeA); // newer time first
  });

  return tasks;
}

List<TaskItem> sortTasksByDateTimeAscending(List<TaskItem> tasks) {
  tasks.sort((a, b) {
    // Compare by startDate ascending
    final dateCompare = a.startDate!.compareTo(b.startDate!);
    if (dateCompare != 0) return dateCompare;

    // If same date, compare by startTime ascending
    final timeFormat = DateFormat('hh:mm a');
    final timeA = timeFormat.parse(a.startTime!);
    final timeB = timeFormat.parse(b.startTime!);
    return timeA.compareTo(timeB); // older time first
  });

  return tasks;
}