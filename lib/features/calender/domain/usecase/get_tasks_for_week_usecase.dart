import 'package:fpdart/fpdart.dart';
import 'package:hulul/core/error_handler/exceptions.dart';
import 'package:hulul/core/helper/functions.dart';
import 'package:hulul/features/calender/data/repository/calender_repository.dart';
import 'package:hulul/features/orders/data/models/tasks_response.dart';
import 'package:hulul/features/orders/data/repository/orders_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetTasksForWeekUsecase {
  final CalenderRepository ordersRepository;
  GetTasksForWeekUsecase({required this.ordersRepository});

  Future<Either<AppException, TasksResponse>> call(
    DateTime day,
    String langCode,
    String token,    String sort

  ) async {
   return  ordersRepository.getTasksForWeek(day, langCode, token,sort);
   
  }
}
