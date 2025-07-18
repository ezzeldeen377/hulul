import 'package:fpdart/fpdart.dart';
import 'package:hulul/core/error_handler/exceptions.dart';
import 'package:hulul/core/helper/functions.dart';
import 'package:hulul/features/orders/data/models/tasks_response.dart';
import 'package:hulul/features/orders/data/repository/orders_repository.dart';
import 'package:injectable/injectable.dart';
@injectable
class GetPendingOrdersUsecase {
  final OrdersRepository ordersRepository;
  GetPendingOrdersUsecase({required this.ordersRepository});

  Future<Either<AppException, TasksResponse>> call(
    String token,
    String langCode,String sort
  ) async {
      return  ordersRepository.getPendingOrders(token, langCode,sort);
    
    
  }
}
