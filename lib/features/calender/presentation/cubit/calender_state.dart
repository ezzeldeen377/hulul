import 'package:hulul/features/orders/data/models/tasks_response.dart';
import 'package:table_calendar/table_calendar.dart';

enum CalenderStatus {
  initial,
  loadingDayTasks,
  loadingWeekTasks,
  loadingMonthTasks,
  successGetDayTasks,
  successGetWeekTasks,
  successGetMonthTasks,
  failure,
}

extension CalenderStateX on CalenderState {
  bool get isInitial => status == CalenderStatus.initial;
  bool get isLoading => status == CalenderStatus.loadingDayTasks||status == CalenderStatus.loadingWeekTasks||status == CalenderStatus.loadingMonthTasks;
  bool get isSuccessGetDayTasks => status == CalenderStatus.successGetDayTasks;
  bool get isSuccessGetWeekTasks => status == CalenderStatus.successGetWeekTasks;
  bool get isSuccessGetMonthTasks => status == CalenderStatus.successGetMonthTasks;
  bool get isFailure => status == CalenderStatus.failure;
}

class CalenderState {
  final CalenderStatus status;
  final String? message;
  final List<TaskItem> dayTasks;
  final List<TaskItem> weekTasks;
  final List<TaskItem> monthTasks;
  final List<TaskItem> filteredDayTasks;
  final List<TaskItem> filteredWeekTasks;
  final List<TaskItem> filteredMonthTasks;
  final DateTime dayFocusedDay;
  final DateTime? daySelectedDay;
  final DateTime weekFocusedDay;
  final DateTime? weekSelectedDay;
  final DateTime monthFocusedDay;
  final DateTime? monthSelectedDay; 
   final CalendarFormat calendarMonthFormat;


  const CalenderState({
    this.status = CalenderStatus.initial,
    this.message,
    this.dayTasks = const [],
    this.weekTasks = const [],
    this.monthTasks = const [],
    this.filteredDayTasks = const [],
    this.filteredWeekTasks = const [],
    this.filteredMonthTasks = const [],
    required this.dayFocusedDay,
     this.daySelectedDay,
    required this.weekFocusedDay,
     this.weekSelectedDay,
    required this.monthFocusedDay,
     this.monthSelectedDay,
     this.calendarMonthFormat=CalendarFormat.month
  });

  CalenderState copyWith({
    CalenderStatus? status,
    String? message,
    List<TaskItem>? dayTasks,
    List<TaskItem>? weekTasks,
    List<TaskItem>? monthTasks,
    List<TaskItem>? filteredDayTasks,
    List<TaskItem>? filteredWeekTasks,
    List<TaskItem>? filteredMonthTasks,
    DateTime? dayFocusedDay,
    DateTime? daySelectedDay,
    DateTime? weekFocusedDay,
    DateTime? weekSelectedDay,
    DateTime? monthFocusedDay,
    DateTime? monthSelectedDay,
        CalendarFormat? calendarMonthFormat

  }) {
    return CalenderState(
      status: status ?? this.status,
      message: message,
      dayTasks: dayTasks ?? this.dayTasks,
      weekTasks: weekTasks ?? this.weekTasks,
      monthTasks: monthTasks ?? this.monthTasks,
      filteredDayTasks: filteredDayTasks ?? this.filteredDayTasks,
      filteredWeekTasks: filteredWeekTasks ?? this.filteredWeekTasks,
      filteredMonthTasks: filteredMonthTasks ?? this.filteredMonthTasks,
      dayFocusedDay: dayFocusedDay ?? this.dayFocusedDay,
      daySelectedDay: daySelectedDay ?? this.daySelectedDay,
      weekFocusedDay: weekFocusedDay ?? this.weekFocusedDay,
      weekSelectedDay: weekSelectedDay ?? this.weekSelectedDay,
      monthFocusedDay: monthFocusedDay ?? this.monthFocusedDay,
      monthSelectedDay: monthSelectedDay ?? this.monthSelectedDay,
      calendarMonthFormat: calendarMonthFormat??this.calendarMonthFormat
    );
  }

  @override
  String toString() {
    return 'CalenderState(status: $status,weekSelectDay : $weekSelectedDay';
  }
}