import 'dart:convert';
import 'package:hulul/core/constants/api_constants.dart';
import 'package:hulul/core/helper/try_catch.dart';
import 'package:hulul/core/services/network_services.dart';
import 'package:injectable/injectable.dart';

abstract class NotificationsRemoteDataSource {
  Future<Map<String, dynamic>> getUnreadCount(String token, String langCode);
  Future<Map<String, dynamic>> getNotifications(String token, String langCode);
  Future<Map<String, dynamic>> getTasks(String token, String langCode);
}

@Injectable(as: NotificationsRemoteDataSource)
class NotificationsRemoteDataSourceImpl extends NotificationsRemoteDataSource {
  final NetworkServices networkServices;

  NotificationsRemoteDataSourceImpl({required this.networkServices});

  @override
  Future<Map<String, dynamic>> getUnreadCount(String token, String langCode) {
    return executeTryCatchData(() async {
      final response = await networkServices.get(
        ApiConstants.unreadCountEndpoint,
        headers: {'Authorization': 'Bearer $token', 'lang': langCode},
      );
      return jsonDecode(response.body) as Map<String, dynamic>;
    });
  }

  @override
  Future<Map<String, dynamic>> getNotifications(String token, String langCode) {
    return executeTryCatchData(() async {
      final response = await networkServices.get(
        ApiConstants.notificationsEndpoint,
        headers: {'Authorization': 'Bearer $token', 'lang': langCode},
      );
      return jsonDecode(response.body) as Map<String, dynamic>;
    });
  }

  @override
  Future<Map<String, dynamic>> getTasks(String token, String langCode) {
    return executeTryCatchData(() async {
      final response = await networkServices.post(
        ApiConstants.tasksEndpoint,
        {
          "status": [],
          "start_date": null,
          "end_date": null,
          "sort": "desc"
        },
        headers: {'token': token, 'lang': langCode},
      );
      return jsonDecode(response.body) as Map<String, dynamic>;
    });
  }
}
