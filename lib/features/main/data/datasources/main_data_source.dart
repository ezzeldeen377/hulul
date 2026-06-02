import 'dart:convert';

import 'package:hulul/core/constants/api_constants.dart';
import 'package:hulul/core/helper/try_catch.dart';
import 'package:hulul/core/services/network_services.dart';
import 'package:injectable/injectable.dart';

abstract class MainDataSource {
  Future<Map<String, dynamic>> getMasterData(String langCode);
  Future<Map<String, dynamic>> getHomeData(String token, String langCode);
  Future<Map<String, dynamic>> getServices(String langCode, {String? token});
}

@Injectable(as: MainDataSource)
class MainDataSourceImpl implements MainDataSource {
  final NetworkServices networkServices;
  MainDataSourceImpl({required this.networkServices});

  @override
  Future<Map<String, dynamic>> getMasterData(String langCode) async {
    return executeTryCatchData(() async {
      final response = await networkServices.get(
        ApiConstants.masterEndPoint,
        headers: {"Accept": "application/json", "lang": langCode},
      );

      return jsonDecode(response.body);
    });
  }

  @override
  Future<Map<String, dynamic>> getHomeData(
    String token,
    String langCode,
  ) async {
    return executeTryCatchData(() async {
      final response = await networkServices.get(
        ApiConstants.homeEndpoint,
        headers: {
          "Accept": "application/json",
          "lang": langCode,
          "Authorization": "Bearer $token",
        },
      );

      return jsonDecode(response.body);
    });
  }

  @override
  Future<Map<String, dynamic>> getServices(
    String langCode, {
    String? token,
  }) async {
    return executeTryCatchData(() async {
      final response = await networkServices.get(
        ApiConstants.servicesEndpoint,
        headers: {
          "Accept": "application/json",
          "lang": langCode,
          if (token != null) "Authorization": "Bearer $token",
        },
      );

      return jsonDecode(response.body);
    });
  }
}
