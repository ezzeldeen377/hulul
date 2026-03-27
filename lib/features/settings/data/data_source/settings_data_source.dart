import 'dart:convert';

import 'package:hulul/core/constants/api_constants.dart';
import 'package:hulul/core/helper/try_catch.dart';
import 'package:hulul/core/services/network_services.dart';
import 'package:injectable/injectable.dart';

abstract class SettingsDataSource {
  Future<Map<String, dynamic>> getUnderTakings(String token, String langCode);
  Future<Map<String, dynamic>> getPayments(String token, String langCode);
  Future<Map<String, dynamic>> deactivateAccount(String token, String langCode);
  Future<Map<String, dynamic>> payInvoice(String token, String langCode, int paymentId);
}

@Injectable(as: SettingsDataSource)
class SettingsDataSourceImpl implements SettingsDataSource {
  final NetworkServices _networkServices;
  SettingsDataSourceImpl(this._networkServices);

  @override
  Future<Map<String, dynamic>> getUnderTakings(String token, String langCode) {
    return executeTryCatchData(() async {
      final response = await _networkServices.post(
        ApiConstants.undertakingsEndPoint,
        {},
        headers: {"lang": langCode, "token": token},
      );
      print(response.body);
      return jsonDecode(response.body)
          as Map<String, dynamic>; // If using Dio, or jsonDecode if using http
    });
  }

  @override
  Future<Map<String, dynamic>> getPayments(String token, String langCode) {
    return executeTryCatchData(() async {
      final response = await _networkServices.get(
        ApiConstants.paymentsEndPoint,
        headers: {"lang": langCode, "token": token},
      );
      print(response.body);
      return jsonDecode(response.body)
          as Map<String, dynamic>; // If using Dio, or jsonDecode if using http
    });
  }

  @override
  Future<Map<String, dynamic>> deactivateAccount(String token, String langCode) {
    return executeTryCatchData(() async {
      final response = await _networkServices.post(
        ApiConstants.deactivateAccountEndpoint,
        {},
        headers: {"lang": langCode, "token": token},
      );
      print(response.body);
      return jsonDecode(response.body) as Map<String, dynamic>;
    });
  }

  @override
  Future<Map<String, dynamic>> payInvoice(String token, String langCode, int paymentId) {
    return executeTryCatchData(() async {
      final response = await _networkServices.post(
        ApiConstants.payInvoiceEndpoint(paymentId),
        {},
        headers: {"lang": langCode, "token": token},
      );
      print(response.body);
      return jsonDecode(response.body) as Map<String, dynamic>;
    });
  }
}
