class AttendanceDayInfo {
  final String checkIn;
  final String checkOut;
  final String status;

  AttendanceDayInfo({
    required this.checkIn,
    required this.checkOut,
    required this.status,
  });
}

class AttendanceMonthInfo {
  final int workingDays;
  final int delays;
  final int absences;
  final int earlyLeaves;

  AttendanceMonthInfo({
    required this.workingDays,
    required this.delays,
    required this.absences,
    required this.earlyLeaves,
  });
}
