import 'package:fpdart/fpdart.dart';
import 'package:hulul/core/error_handler/exceptions.dart';
import 'package:hulul/core/helper/functions.dart';
import 'package:hulul/features/calender/data/repository/calender_repository.dart';
import 'package:hulul/features/orders/data/models/tasks_response.dart';
import 'package:hulul/features/orders/data/repository/orders_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetTasksForMonthUsecase {
  final CalenderRepository ordersRepository;
  GetTasksForMonthUsecase({required this.ordersRepository});

  Future<Either<AppException, TasksResponse>> call(
    DateTime day,
    String langCode,
    String token,    String sort

  ) async {
    return ordersRepository.getTasksForMonth(day, langCode, token,sort);
   
  }
}
