import 'package:fpdart/fpdart.dart';
import 'package:hulul/core/error_handler/exceptions.dart';
import 'package:hulul/core/helper/try_catch.dart';
import 'package:hulul/features/main/data/models/request_order_model.dart';
import 'package:hulul/features/orders/data/data_source/orders_remote_data_source.dart';
import 'package:hulul/features/orders/data/models/review_model.dart';
import 'package:hulul/features/orders/data/models/tasks_response.dart';
import 'package:hulul/features/orders/data/models/tracking_response.dart';
import 'package:injectable/injectable.dart';

abstract class OrdersRepository {
  Future<Either<AppException, TasksResponse>> getOrders(
    String token,
    String langCode,
    String sort,
  );
  Future<Either<AppException, TasksResponse>> getPendingOrders(
    String token,
    String langCode,
    String sort,
  );
  Future<Either<AppException, TasksResponse>> getWaitingOrders(
    String token,
    String langCode,
    String sort,
  );
  Future<Either<AppException, TasksResponse>> getCompleteOrders(
    String token,
    String langCode,
    String sort,
  );
  Future<Either<AppException, Map<String, dynamic>>> createOrder(
    String token,
    String langCode,
    RequestOrderModel order,
  );
  Future<Either<AppException, ReviewResponse>> rateTask(
    String token,
    String langCode,
    String taskId,
    String rating,
  );
  Future<Either<AppException, TrackingResponse>> getTrackingTask(
    String token,
    String langCode,
    int taskId,
  );
}

@Injectable(as: OrdersRepository)
class OrdersRepositoryImpl implements OrdersRepository {
  final OrdersRemoteDataSource remoteDataSource;
  OrdersRepositoryImpl({required this.remoteDataSource});
  @override
  Future<Either<AppException, TasksResponse>> getOrders(
    String token,
    String langCode,
    String sort,
  ) {
    return executeTryCatchRepo(() async {
      final response = await remoteDataSource.getOrders(token, langCode, sort);
      return TasksResponse.fromJson(response);
    });
  }

  @override
  Future<Either<AppException, TasksResponse>> getPendingOrders(
    String token,
    String langCode,
    String sort,
  ) {
    return executeTryCatchRepo(() async {
      final response = await remoteDataSource.getPendingOrders(
        token,
        langCode,
        sort,
      );
      return TasksResponse.fromJson(response);
    });
  }

  @override
  Future<Either<AppException, TasksResponse>> getWaitingOrders(
    String token,
    String langCode,
    String sort,
  ) {
    return executeTryCatchRepo(() async {
      final response = await remoteDataSource.getWaitingOrders(
        token,
        langCode,
        sort,
      );
      return TasksResponse.fromJson(response);
    });
  }

  @override
  Future<Either<AppException, TasksResponse>> getCompleteOrders(
    String token,
    String langCode,
    String sort,
  ) {
    return executeTryCatchRepo(() async {
      final response = await remoteDataSource.getCompleteOrders(
        token,
        langCode,
        sort,
      );
      return TasksResponse.fromJson(response);
    });
  }

  @override
  Future<Either<AppException, Map<String, dynamic>>> createOrder(
    String token,
    String langCode,
    RequestOrderModel order,
  ) {
    return executeTryCatchRepo(() async {
      final response = await remoteDataSource.createOrder(
        token,
        langCode,
        order,
      );
      return response;
    });
  }

  @override
  Future<Either<AppException, ReviewResponse>> rateTask(
    String token,
    String langCode,
    String taskId,
    String rating,
  ) async {
    return executeTryCatchRepo(() async {
      final response = await remoteDataSource.rateTask(
        token,
        langCode,
        taskId,
        rating,
      );
      return ReviewResponse.fromJson(response);
    });
  }

  @override
  Future<Either<AppException, TrackingResponse>> getTrackingTask(
    String token,
    String langCode,
    int taskId,
  ) {
    return executeTryCatchRepo(() async {
      final response = await remoteDataSource.getTrackingTask(
        token,
        langCode,
        taskId,
      );
      return TrackingResponse.fromJson(response);
    });
  }
}
