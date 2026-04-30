import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hulul/features/calender/data/repository/calender_repository.dart';
import 'package:hulul/features/calender/domain/usecase/get_tasks_for_day_usecase.dart';
import 'package:hulul/features/calender/domain/usecase/get_tasks_for_month_usecase.dart';
import 'package:hulul/features/calender/domain/usecase/get_tasks_for_week_usecase.dart';
import 'package:hulul/features/calender/presentation/cubit/calender_state.dart';
import 'package:injectable/injectable.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';

@injectable
class CalenderCubit extends Cubit<CalenderState> {
  CalenderCubit(this.tasksForDayUsecase, this.tasksForWeekUsecase, this.tasksForMonthUsecase,)
    : super(
        CalenderState(
          dayFocusedDay: DateTime.now(),
          monthFocusedDay: DateTime.now(),
          weekFocusedDay: DateTime.now(),
          daySelectedDay: null,
          weekSelectedDay: null,
          monthSelectedDay: null,
        ),
      );
      final GetTasksForDayUsecase tasksForDayUsecase;
      final GetTasksForWeekUsecase tasksForWeekUsecase;
      final GetTasksForMonthUsecase tasksForMonthUsecase;

  void safeEmit(CalenderState newState) {
    if (!isClosed) {
      emit(newState);
    }
  }

  void onDaySelected(DateTime selectedDay) {
    safeEmit(
      state.copyWith(daySelectedDay: selectedDay, dayFocusedDay: selectedDay),
    );
  }

  void onWeekSelected(DateTime selectedDay) {
    final filteredTasks =
        state.weekTasks.where((task) {
          final taskDate = DateFormat('yyyy-MM-dd').format(task.startDate!);
          final selectedDate = DateFormat('yyyy-MM-dd').format(selectedDay);
          return taskDate == selectedDate;
        }).toList();
    safeEmit(
      state.copyWith(
        weekSelectedDay: selectedDay,
        weekFocusedDay: selectedDay,
        filteredWeekTasks:
            filteredTasks, // ✅ update dayTasks with filtered result
      ),
    );
  }
void onChangeCalendarFormat(CalendarFormat format) {
  safeEmit(
    state.copyWith(
      calendarMonthFormat: format,
    ),
  );
}
  void onMonthSelected(DateTime selectedDay) {
     final filteredTasks =
        state.monthTasks.where((task) {
          final taskDate = DateFormat('yyyy-MM-dd').format(task.startDate!);
          final selectedDate = DateFormat('yyyy-MM-dd').format(selectedDay);
          return taskDate == selectedDate;
        }).toList();
    safeEmit(
      state.copyWith(
        monthSelectedDay: selectedDay,
        monthFocusedDay: selectedDay,
        filteredMonthTasks: filteredTasks
      ),
    );
  }

  Future<void> getDaysTasks(DateTime day, String token, String langCode  ,  String sort
) async {
    safeEmit(state.copyWith(status: CalenderStatus.loadingDayTasks));
    final response = await tasksForDayUsecase(day, langCode, token,sort);
    response.fold(
      (l) => safeEmit(
        state.copyWith(status: CalenderStatus.failure, message: l.message),
      ),
      (r) => safeEmit(
        state.copyWith(
          status: CalenderStatus.successGetDayTasks,
          dayTasks: r.data,
          filteredDayTasks: r.data,
        ),
      ),
    );
  }

  Future<void> getWeekTasks(
    DateTime startDay,
    String token,
    String langCode,    String sort

  ) async {
    safeEmit(
      state.copyWith(
        status: CalenderStatus.loadingWeekTasks,
        weekFocusedDay: startDay,
      ),
    );
    final response = await tasksForWeekUsecase(
      startDay,
      langCode,
      token,sort
    );
    response.fold(
      (l) => safeEmit(
        state.copyWith(
          status: CalenderStatus.failure,
          message: l.message,
          weekFocusedDay: startDay,
        ),
      ),
      (r) => safeEmit(
        state.copyWith(
          status: CalenderStatus.successGetWeekTasks,
          weekTasks: r.data,
          filteredWeekTasks: r.data,
          weekFocusedDay: startDay,
        ),
      ),
    );
  }

  Future<void> getMonthTasks(
    DateTime startDay,
    String token,
    String langCode,    String sort

  ) async {
    safeEmit(
      state.copyWith(
        status: CalenderStatus.loadingMonthTasks,
        monthFocusedDay: startDay,
      ),
    );
    final response = await tasksForMonthUsecase(
      startDay,
      langCode,
      token,sort
    );
    response.fold(
      (l) => safeEmit(
        state.copyWith(
          status: CalenderStatus.failure,
          message: l.message,
          monthFocusedDay: startDay,
        ),
      ),
      (r) => safeEmit(
        state.copyWith(
          status: CalenderStatus.successGetMonthTasks,
          monthTasks: r.data,
          filteredMonthTasks: r.data,
          monthFocusedDay: startDay,
        ),
      ),
    );
  }
}
