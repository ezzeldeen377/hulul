import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:hulul/core/constants/api_constants.dart';
import 'package:hulul/core/helper/try_catch.dart';
import 'package:hulul/core/services/network_services.dart';
import 'package:injectable/injectable.dart';

abstract class ComplaintRemoteDataSource {
  Future<Map<String, dynamic>> getComplaints({
    required String token,
    required String langCode,
  });
  Future<Map<String, dynamic>> createComplaint({
    required String token,
    required String langCode,
    required String subject,
    required String description,
    File? attachment,
  });
  Future<Map<String, dynamic>> getComplaintDetails({
    required int id,
    required String token,
    required String langCode,
  });
  Future<Map<String, dynamic>> replyToComplaint({
    required int id,
    required String token,
    required String langCode,
    required String message,
    int? rating,
  });
}

@Injectable(as: ComplaintRemoteDataSource)
class ComplaintRemoteDataSourceImpl extends ComplaintRemoteDataSource {
  final NetworkServices networkServices;

  ComplaintRemoteDataSourceImpl({required this.networkServices});

  @override
  Future<Map<String, dynamic>> getComplaints({
    required String token,
    required String langCode,
  }) {
    return executeTryCatchData(() async {
      final response = await networkServices.get(
        ApiConstants.complaintsEndpoint,
        headers: {"lang": langCode, "token": token},
      );
      return jsonDecode(response.body) as Map<String, dynamic>;
    });
  }

  @override
  Future<Map<String, dynamic>> createComplaint({
    required String token,
    required String langCode,
    required String subject,
    required String description,
    File? attachment,
  }) {
    return executeTryCatchData(() async {
      final fields = {
        'subject_ar': subject,
        'description_ar': description,
      };

      final List<http.MultipartFile> files = [];
      if (attachment != null) {
        files.add(
          await http.MultipartFile.fromPath(
            'attachment',
            attachment.path,
          ),
        );
      }

      final streamedResponse = await networkServices.postMultipart(
        ApiConstants.createComplaintEndpoint,
        fields: fields,
        files: files,
        headers: {"lang": langCode, "token": token},
      );

      final responseString = await streamedResponse.stream.bytesToString();
      return jsonDecode(responseString) as Map<String, dynamic>;
    });
  }

  @override
  Future<Map<String, dynamic>> getComplaintDetails({
    required int id,
    required String token,
    required String langCode,
  }) {
    return executeTryCatchData(() async {
      final response = await networkServices.get(
        ApiConstants.complaintDetailsEndpoint(id),
        headers: {"lang": langCode, "token": token},
      );
      return jsonDecode(response.body) as Map<String, dynamic>;
    });
  }

  @override
  Future<Map<String, dynamic>> replyToComplaint({
    required int id,
    required String token,
    required String langCode,
    required String message,
    int? rating,
  }) {
    return executeTryCatchData(() async {
      final body = {
        'message_ar': message,
        if (rating != null) 'satisfaction_rating': rating,
      };

      final response = await networkServices.post(
        ApiConstants.replyToComplaintEndpoint(id),
        body,
        headers: {"lang": langCode, "token": token},
      );
      return jsonDecode(response.body) as Map<String, dynamic>;
    });
  }
}
