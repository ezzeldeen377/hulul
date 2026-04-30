import 'dart:convert';

import 'package:hulul/core/constants/api_constants.dart';
import 'package:hulul/core/helper/try_catch.dart';
import 'package:hulul/core/services/network_services.dart';
import 'package:injectable/injectable.dart';
import 'package:intl/intl.dart';

abstract class CalenderDataSource {
  Future<Map<String, dynamic>> getTasksForDay(
    DateTime day,
    String langCode,
    String token,
    String sort,
  );
  Future<Map<String, dynamic>> getTasksForInterval(
    DateTime startDay,
    DateTime endDay,
    String langCode,
    String token,
    String sort,
  );
}

@Injectable(as: CalenderDataSource)
class CalenderDataSourceImpl implements CalenderDataSource {
  final NetworkServices _networkServices;
  CalenderDataSourceImpl(this._networkServices);

  @override
  Future<Map<String, dynamic>> getTasksForDay(
    DateTime day,
    String langCode,
    String token,
        String sort

  ) async {
    return executeTryCatchData(() async {
      final response = await _networkServices.post(
        ApiConstants.tasksEndpoint,
        {'start_date': DateFormat('yyyy-MM-dd').format(day)},
        headers: {"lang": langCode, "token": token,"sort":sort},
      );

      return jsonDecode(response.body) as Map<String, dynamic>;
    });
  }

  @override
  Future<Map<String, dynamic>> getTasksForInterval(
    DateTime startDay,
    DateTime endDay,
    String langCode,
    String token,
        String sort

  ) async {
    return executeTryCatchData(() async {
      print("startDay: $startDay");
      print("endDay: $endDay");
      final response = await _networkServices.post(
        ApiConstants.tasksEndpoint,
        {
          'start_date': DateFormat('yyyy-MM-dd').format(startDay),
          'end_date': DateFormat('yyyy-MM-dd').format(endDay),
        },
        headers: {"lang": langCode, "token": token,"sort":sort},
      );

      return jsonDecode(response.body) as Map<String, dynamic>;
    });
  }
}
