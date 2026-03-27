import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:hulul/core/constants/api_constants.dart';
import 'package:hulul/core/error_handler/exceptions.dart';
import 'package:hulul/core/helper/try_catch.dart';
import 'package:hulul/core/services/network_services.dart';
import 'package:hulul/features/main/data/models/request_order_model.dart';
import 'package:injectable/injectable.dart';
import 'package:http_parser/http_parser.dart';
import 'package:intl/intl.dart';

abstract class OrdersRemoteDataSource {
  Future<Map<String, dynamic>> getOrders(
    String token,
    String langCode,
    String sort,
  );
  Future<Map<String, dynamic>> getPendingOrders(
    String token,
    String langCode,
    String sort,
  );
  Future<Map<String, dynamic>> getWaitingOrders(
    String token,
    String langCode,
    String sort,
  );
  Future<Map<String, dynamic>> getCompleteOrders(
    String token,
    String langCode,
    String sort,
  );
  Future<Map<String, dynamic>> createOrder(
    String token,
    String langCode,
    RequestOrderModel order,
  );
  Future<Map<String, dynamic>> rateTask(
    String token,
    String langCode,
    String taskId,
    String rating,
  );
  Future<Map<String, dynamic>> getTrackingTask(
    String token,
    String langCode,
    int taskId,
  );
}

@Injectable(as: OrdersRemoteDataSource)
class OrdersRemoteDataSourceImpl implements OrdersRemoteDataSource {
  final NetworkServices networkServices;
  OrdersRemoteDataSourceImpl({required this.networkServices});

  @override
  Future<Map<String, dynamic>> getTrackingTask(
    String token,
    String langCode,
    int taskId,
  ) {
    return executeTryCatchData(() async {
      final response = await networkServices.get(
        ApiConstants.trackingTaskEndpoint(taskId),
        headers: {"lang": langCode, 'token': token},
      );
      return jsonDecode(response.body) as Map<String, dynamic>;
    });
  }

  @override
  Future<Map<String, dynamic>> getOrders(
    String token,
    String langCode,
    String sort,
  ) {
    return executeTryCatchData(() async {
      final response = await networkServices.post(
        ApiConstants.tasksEndpoint,
        {},
        headers: {"lang": langCode, 'token': token, "sort": sort},
      );
      return jsonDecode(response.body)
          as Map<String, dynamic>; // If using Dio, or jsonDecode if using http
    });
  }

  @override
  Future<Map<String, dynamic>> getPendingOrders(
    String token,
    String langCode,
    String sort,
  ) {
    return executeTryCatchData(() async {
      final response = await networkServices.post(
        ApiConstants.tasksEndpoint,
        {
          "status": ["pending"]
        },
        headers: {"lang": langCode, 'token': token, "sort": sort},
      );
      return jsonDecode(response.body) as Map<String, dynamic>;
    });
  }

  @override
  Future<Map<String, dynamic>> getWaitingOrders(
    String token,
    String langCode,
    String sort,
  ) {
    return executeTryCatchData(() async {
      final response = await networkServices.post(
        ApiConstants.tasksEndpoint,
        {
          "status": [
            "waiting",
            "on_the_way",
            "arrived",
            "in_progress",
            "on_hold",
            "late"
          ]
        },
        headers: {"lang": langCode, 'token': token, "sort": sort},
      );
      return jsonDecode(response.body) as Map<String, dynamic>;
    });
  }

  @override
  Future<Map<String, dynamic>> getCompleteOrders(
    String token,
    String langCode,
    String sort,
  ) {
    return executeTryCatchData(() async {
      final response = await networkServices.post(
        ApiConstants.tasksEndpoint,
        {
          "status": ["cancelled", "completed"]
        },
        headers: {"lang": langCode, 'token': token, "sort": sort},
      );
      return jsonDecode(response.body) as Map<String, dynamic>;
    });
  }

  @override
  Future<Map<String, dynamic>> createOrder(
    String token,
    String langCode,
    RequestOrderModel order,
  ) {
    return executeTryCatchData(() async {
      final uri = Uri.parse(
        ApiConstants.baseUrl + ApiConstants.createTaskEndpoint,
      );
      final request = http.MultipartRequest('POST', uri);

      // Add headers
      request.headers["token"] = token;
      request.headers["lang"] = langCode;
      request.headers["Accept"] = "application/json";

      // Add fields
      request.fields['details'] = order.details;
      request.fields['client_id'] = order.clientId.toString();
      request.fields['type_id'] = order.typeId.toString();
      request.fields['start_date'] = DateFormat(
        'yyyy-MM-dd',
      ).format(order.startDate);
      request.fields['start_time'] = order.startTime;
      request.fields['end_time'] = order.endTime;
      request.fields['building_id'] = order.buildingId.toString();
      request.fields['task_building_address'] = order.taskBuildingAddress;
      request.fields['task_building_latitude'] =
          order.taskBuildingLatitude.toString();
      request.fields['task_building_longitude'] =
          order.taskBuildingLongitude.toString();

      // Add multiple image files
      if (order.attachment.isNotEmpty) {
        for (var attachment in order.attachment) {
          final file = File(attachment.path);
          final fileStream = await http.MultipartFile.fromPath(
            'attachments[]', // 👈 Array notation as expected by backend
            file.path,
            contentType: MediaType('image', 'jpeg'), // optional but recommended
          );
          request.files.add(fileStream);
        }
      }

      // Send the request
      final response = await request.send();

      final responseData = await response.stream.bytesToString();
      final decoded = jsonDecode(responseData) as Map<String, dynamic>;

      if (response.statusCode >= 200 && response.statusCode < 300) {
        return decoded;
      } else {
        print(decoded);
        throw AppException(
          decoded['message'] ?? 'Unexpected error',
          statusCode: response.statusCode,
        );
      }
    });
  }

  @override
  Future<Map<String, dynamic>> rateTask(
    String token,
    String langCode,
    String taskId,
    String rating,
  ) {
    return executeTryCatchData(() async {
      final response = await networkServices.post(
        ApiConstants.reviewEndPoint,
        {"task_id": taskId, "rating": double.parse(rating)},
        headers: {"lang": langCode, 'token': token},
      );
      return jsonDecode(response.body)
          as Map<String, dynamic>; // If using Dio, or jsonDecode if using http
    });
  }
}
