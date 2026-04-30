import 'dart:convert';
import 'package:http/http.dart' as http;

import 'package:hulul/core/constants/api_constants.dart';
import 'package:hulul/core/helper/try_catch.dart';
import 'package:hulul/core/services/network_services.dart';
import 'package:injectable/injectable.dart';

abstract class SettingsDataSource {
  Future<Map<String, dynamic>> getUnderTakings(String token, String langCode);
  Future<Map<String, dynamic>> attachUndertakingSignature(
    String token,
    String langCode,
    int taskId,
    int undertakingId,
    List<int> attachmentBytes,
  );
  Future<Map<String, dynamic>> acceptUndertaking(
    String token,
    String langCode,
    int undertakingId,
  );
  Future<Map<String, dynamic>> rejectUndertaking(
    String token,
    String langCode,
    int undertakingId,
    String rejectionReason,
  );
  Future<Map<String, dynamic>> getPayments(String token, String langCode);
  Future<Map<String, dynamic>> deactivateAccount(String token, String langCode);
  Future<Map<String, dynamic>> payInvoice(
    String token,
    String langCode,
    int paymentId,
  );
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
  Future<Map<String, dynamic>> attachUndertakingSignature(
    String token,
    String langCode,
    int taskId,
    int undertakingId,
    List<int> attachmentBytes,
  ) {
    return executeTryCatchData(() async {
      final streamedResponse = await _networkServices.postMultipart(
        ApiConstants.attachUndertakingSignatureEndpoint,
        fields: {
          'task_id': taskId.toString(),
          'undertaking_id': undertakingId.toString(),
        },
        files: [
          http.MultipartFile.fromBytes(
            'undertaking_attachment',
            attachmentBytes,
            filename: 'undertaking_$undertakingId.pdf',
          ),
        ],
        headers: {'lang': langCode, 'token': token},
      );
      final responseBody = await streamedResponse.stream.bytesToString();
      return jsonDecode(responseBody) as Map<String, dynamic>;
    });
  }

  @override
  Future<Map<String, dynamic>> acceptUndertaking(
    String token,
    String langCode,
    int undertakingId,
  ) {
    return executeTryCatchData(() async {
      final response = await _networkServices.post(
        ApiConstants.acceptUndertakingEndpoint,
        {"undertaking_id": undertakingId},
        headers: {"lang": langCode, "token": token},
      );
      print(response.body);
      return jsonDecode(response.body) as Map<String, dynamic>;
    });
  }

  @override
  Future<Map<String, dynamic>> rejectUndertaking(
    String token,
    String langCode,
    int undertakingId,
    String rejectionReason,
  ) {
    return executeTryCatchData(() async {
      final response = await _networkServices.post(
        ApiConstants.rejectUndertakingEndpoint,
        {"undertaking_id": undertakingId, "rejection_reason": rejectionReason},
        headers: {"lang": langCode, "token": token},
      );
      print(response.body);
      return jsonDecode(response.body) as Map<String, dynamic>;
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
  Future<Map<String, dynamic>> deactivateAccount(
    String token,
    String langCode,
  ) {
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
  Future<Map<String, dynamic>> payInvoice(
    String token,
    String langCode,
    int paymentId,
  ) {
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
