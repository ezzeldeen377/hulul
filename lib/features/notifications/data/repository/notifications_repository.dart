import 'package:fpdart/fpdart.dart';
import 'package:hulul/core/error_handler/exceptions.dart';
import 'package:hulul/core/helper/try_catch.dart';
import 'package:hulul/features/notifications/data/datasources/notifications_remote_data_source.dart';
import 'package:hulul/features/notifications/data/models/notifications_response.dart';
import 'package:hulul/features/notifications/data/models/unread_count_response.dart';
import 'package:hulul/features/orders/data/models/tasks_response.dart';
import 'package:injectable/injectable.dart';

abstract class NotificationsRepository {
  Future<Either<AppException, UnreadCountResponse>> getUnreadCount(
    String token,
    String langCode,
  );
  Future<Either<AppException, NotificationsResponse>> getNotifications(
    String token,
    String langCode,
  );
  Future<Either<AppException, TasksResponse>> getTasks(
    String token,
    String langCode,
  );
}

@Injectable(as: NotificationsRepository)
class NotificationsRepositoryImpl extends NotificationsRepository {
  final NotificationsRemoteDataSource remoteDataSource;

  NotificationsRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<AppException, UnreadCountResponse>> getUnreadCount(
    String token,
    String langCode,
  ) {
    return executeTryCatchRepo(() async {
      final response = await remoteDataSource.getUnreadCount(token, langCode);
      return UnreadCountResponse.fromJson(response);
    });
  }

  @override
  Future<Either<AppException, NotificationsResponse>> getNotifications(
    String token,
    String langCode,
  ) {
    return executeTryCatchRepo(() async {
      final response = await remoteDataSource.getNotifications(token, langCode);
      return NotificationsResponse.fromJson(response);
    });
  }

  @override
  Future<Either<AppException, TasksResponse>> getTasks(
    String token,
    String langCode,
  ) {
    return executeTryCatchRepo(() async {
      final response = await remoteDataSource.getTasks(token, langCode);
      return TasksResponse.fromJson(response);
    });
  }
}
