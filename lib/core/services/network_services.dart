import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:hulul/core/constants/api_constants.dart';
import 'package:hulul/core/error_handler/exceptions.dart';
import 'package:injectable/injectable.dart';

@singleton
class NetworkServices {
  // Private constructor

  final String baseUrl = ApiConstants.baseUrl; // Change this as needed

  // GET request
  Future<http.Response> get(
    String endpoint, {
    Map<String, String>? headers,
  }) async {
    final url = Uri.parse('$baseUrl$endpoint');
    try {
      final response = await http.get(url, headers: headers);
      _handleErrors(response);
      return response;
    } catch (e) {
      rethrow;
    }
  }

  // POST request
  Future<http.Response> post(
    String endpoint,
    Map<String, dynamic> body, {
    Map<String, String>? headers,
  }) async {
    try {
      final url = Uri.parse('$baseUrl$endpoint');

      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
          "Accept": "application/json",
          if (headers != null) ...headers,
        },
        body: jsonEncode(body),
      );
      
      _handleErrors(response);
      return response;
    } catch (e) {
      print("%%%%%%%%%%%%%%%%%");
      rethrow;
    }
  }

  Future<http.StreamedResponse> postMultipart(
    String endpoint, {
    required Map<String, String> fields,
    required List<http.MultipartFile> files,
    Map<String, String>? headers,
  }) async {
    final url = Uri.parse('$baseUrl$endpoint');

    try {
      final request = http.MultipartRequest('POST', url);

      // Add fields (non-file form data)
      request.fields.addAll(fields);

      // Add files (like images)
      request.files.addAll(files);

      // Add headers
      if (headers != null) {
        request.headers.addAll(headers);
      }

      final streamedResponse = await request.send();

      if (streamedResponse.statusCode < 200 ||
          streamedResponse.statusCode >= 300) {
        final responseString = await streamedResponse.stream.bytesToString();
        final decoded = jsonDecode(responseString) as Map<String, dynamic>;
        throw AppException(
          decoded['message'],
          statusCode: streamedResponse.statusCode,
        );
      }

      return streamedResponse;
    } catch (e) {
      rethrow;
    }
  }

 void _handleErrors(http.Response response) {
  if (response.statusCode < 200 || response.statusCode >= 300) {
    print(response.body);
    final decoded = jsonDecode(response.body) as Map<String, dynamic>;
    throw AppException(
      decoded['message'] ?? 'Unexpected error',
      statusCode: response.statusCode,
    );
  }
}
}
