import 'package:fpdart/fpdart.dart';
import 'package:hulul/core/error_handler/exceptions.dart';
import 'package:hulul/core/helper/date_helper.dart';
import 'package:hulul/core/helper/try_catch.dart';
import 'package:hulul/features/calender/data/data_source/calender_data_source.dart';
import 'package:hulul/features/orders/data/models/tasks_response.dart';
import 'package:injectable/injectable.dart';

abstract class CalenderRepository {
  Future<Either<AppException, TasksResponse>> getTasksForDay(
    DateTime day,
    String langCode,
    String token,
    String sort,
  );
  Future<Either<AppException, TasksResponse>> getTasksForWeek(
    DateTime day,
    String langCode,
    String token,
    String sort,
  );
  Future<Either<AppException, TasksResponse>> getTasksForMonth(
    DateTime day,
    String langCode,
    String token,
    String sort,
  );
}

@Injectable(as: CalenderRepository)
class CalenderRepositoryImpl implements CalenderRepository {
  final CalenderDataSource _calenderDataSource;
  CalenderRepositoryImpl(this._calenderDataSource);

  @override
  Future<Either<AppException, TasksResponse>> getTasksForDay(
    DateTime day,
    String langCode,
    String token,
    String sort,
  ) {
    return executeTryCatchRepo(() async {
      final response = await _calenderDataSource.getTasksForDay(
        day,
        langCode,
        token,
        sort,
      );
      return TasksResponse.fromJson(response);
    });
  }

  @override
  Future<Either<AppException, TasksResponse>> getTasksForMonth(
    DateTime day,
    String langCode,
    String token,
    String sort,
  ) {
    // Create new DateTime objects for first and last day of the month
    final firstDayOfMonth = DateTime(day.year, day.month, 1);
    final lastDayOfMonth = DateTime(day.year, day.month + 1, 0);
    return executeTryCatchRepo(() async {
      final response = await _calenderDataSource.getTasksForInterval(
        firstDayOfMonth,
        lastDayOfMonth,
        langCode,
        token,
        sort,
      );
      return TasksResponse.fromJson(response);
    });
  }

  @override
  Future<Either<AppException, TasksResponse>> getTasksForWeek(
    DateTime day,
    String langCode,
    String token,
    String sort,
  ) {
    final firstDayOfWeek = DateHelper.getFirstDayOfWeek(day);
    final lastDayOfWeek = DateHelper.getLastDayOfWeek(day);

    return executeTryCatchRepo(() async {
      final response = await _calenderDataSource.getTasksForInterval(
        firstDayOfWeek,
        lastDayOfWeek,
        langCode,
        token,
        sort,
      );
      return TasksResponse.fromJson(response);
    });
  }
}
