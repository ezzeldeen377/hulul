import 'dart:convert';

import 'package:http/http.dart';
import 'package:hulul/core/constants/api_constants.dart';
import 'package:hulul/core/helper/try_catch.dart';
import 'package:hulul/core/services/network_services.dart';
import 'package:hulul/features/auth/data/models/login_response.dart';
import 'package:image_picker/image_picker.dart';
import 'package:injectable/injectable.dart';

abstract class AuthRemoteDataSource {
  Future<Map<String, dynamic>> activeAccount(
    String nationalId,
    String langCode,
  );
  Future<Map<String, dynamic>> forgetPassword(
    String nationalId,
    String langCode,
  );
  Future<Map<String, dynamic>> verifyCode(
    String nationalId,
    String code,
    String langCode,
  );
  Future<Map<String, dynamic>> createPassword(
    String nationalId,
    String password,
    String langCode,
  );
  Future<Map<String, dynamic>> changePassword(
    String currentPassword,
    String newPassword,
    String confirmPassword,
    String token,
  );
  Future<Map<String, dynamic>> login(
    String nationalId,
    String password,
    bool rememberMe,
    String langCode,
  );
  Future<Map<String, dynamic>> logout(String token);

  Future<Map<String, dynamic>> getUser(String token, String langCode);
  Future<Map<String, dynamic>> updateProfile(
    String token,
    UserModel user,
    String langCode,
    XFile? image,
  );
  Future<Map<String, dynamic>> updateFcmToken(
    String token,
    String fcmToken,
    String langCode,
  );
  Future<Map<String, dynamic>> deactivateAccount(
    String token,
    String langCode,
  );
  Future<Map<String, dynamic>> verifyAfterLogin(
    String nationalId,
    String code,
    String langCode,
  );
}

@Injectable(as: AuthRemoteDataSource)
class AuthRemoteDataSourceImpl extends AuthRemoteDataSource {
  final NetworkServices networkServices;

  AuthRemoteDataSourceImpl({required this.networkServices});

  @override
  Future<Map<String, dynamic>> activeAccount(
    String nationalId,
    String langCode,
  ) {
    return executeTryCatchData(() async {
      final response = await networkServices.post(
        ApiConstants.activeEndpoint,
        {"national_id": nationalId},
        headers: {"lang": langCode},
      );

      return jsonDecode(response.body)
          as Map<String, dynamic>; // If using Dio, or jsonDecode if using http
    });
  }

  @override
  Future<Map<String, dynamic>> verifyCode(
    String nationalId,
    String code,
    String langCode,
  ) {
    return executeTryCatchData(() async {
      final response = await networkServices.post(
        ApiConstants.verityEndpoint,
        {"national_id": nationalId, "otp": code},
        headers: {"lang": langCode},
      );

      return jsonDecode(response.body)
          as Map<String, dynamic>; // If using Dio, or jsonDecode if using http
    });
  }

  @override
  Future<Map<String, dynamic>> createPassword(
    String nationalId,
    String password,
    String langCode,
  ) {
    return executeTryCatchData(() async {
      final response = await networkServices.post(
        ApiConstants.createPasswordEndpoint,
        {
          "national_id": nationalId,
          "password": password,
          "password_confirmation": password,
        },
        headers: {"lang": langCode},
      );

      return jsonDecode(response.body)
          as Map<String, dynamic>; // If using Dio, or jsonDecode if using http
    });
  }

  @override
  Future<Map<String, dynamic>> login(
    String nationalId,
    String password,
    bool rememberMe,
    String langCode,
  ) {
    return executeTryCatchData(() async {
      final response = await networkServices.post(
        ApiConstants.loginEndpoint,
        {
          "national_id": nationalId,
          "password": password,
          "remember_me": rememberMe,
        },
        headers: {"lang": langCode},
      );

      return jsonDecode(response.body)
          as Map<String, dynamic>; // If using Dio, or jsonDecode if using http
    });
  }

  @override
  Future<Map<String, dynamic>> forgetPassword(
    String nationalId,
    String langCode,
  ) {
    print("START");
    return executeTryCatchData(() async {
      final response = await networkServices.post(
        ApiConstants.forgetPasswordEndpoint,
        {"national_id": nationalId},
        headers: {"lang": langCode},
      );

      return jsonDecode(response.body)
          as Map<String, dynamic>; // If using Dio, or jsonDecode if using http
    });
  }

  @override
  Future<Map<String, dynamic>> getUser(String token, String langCode) {
    return executeTryCatchData(() async {
      final response = await networkServices.get(
        ApiConstants.profileEndpoint,

        headers: {"lang": langCode, "token": token},
      );

      return jsonDecode(response.body)
          as Map<String, dynamic>; // If using Dio, or jsonDecode if using http
    });
  }

  @override
  Future<Map<String, dynamic>> updateProfile(
    String token,
    UserModel user,
    String langCode,
    XFile? image,
  ) {
    return executeTryCatchData(() async {
      final fields = {
        'name': user.name,
        'email': user.email ?? '',
        'phone': user.phone,
        'phone2': user.phone2 ?? '',
      };

      final files = <MultipartFile>[];
      if (image != null) {
        files.add(
          await MultipartFile.fromPath(
            'profile_photo',
            image.path,
            filename: image.name,
          ),
        );
      }

      final streamedResponse = await networkServices.postMultipart(
        ApiConstants.updateProfileEndpoint,
        fields: fields,
        files: files,
        headers: {'lang': langCode, 'token': token},
      );

      final responseString = await streamedResponse.stream.bytesToString();
      return jsonDecode(responseString) as Map<String, dynamic>;
    });
  }

  @override
  Future<Map<String, dynamic>> logout(String token) {
    return executeTryCatchData(() async {
      final response = await networkServices.post(
        ApiConstants.logoutEndpoint,
        {},
        headers: {"token": token},
      );

      return jsonDecode(response.body) as Map<String, dynamic>;
    });
  }

  @override
  Future<Map<String, dynamic>> changePassword(
    String currentPassword,
    String newPassword,
    String confirmPassword,
    String token,
  ) {
    return executeTryCatchData(() async {
      print(currentPassword + "c");
      print(newPassword + "new");
      print(confirmPassword + "confirm");
      print(token + "confirm");
      final response = await networkServices.post(
        ApiConstants.updatePasswordEndPoint,
        {
          "current_password": currentPassword,
          "new_password": newPassword,
          "new_password_confirmation": confirmPassword,
        },
        headers: {"token": token},
      );

      return jsonDecode(response.body) as Map<String, dynamic>;
    });
  }

  @override
  Future<Map<String, dynamic>> updateFcmToken(
    String token,
    String fcmToken,
    String langCode,
  ) {
    return executeTryCatchData(() async {
      final response = await networkServices.post(
        ApiConstants.updateFcmTokenEndpoint,
        {"fcm_token": fcmToken},
        headers: {"lang": langCode, "token": token},
      );

      return jsonDecode(response.body) as Map<String, dynamic>;
    });
  }

  @override
  Future<Map<String, dynamic>> deactivateAccount(
    String token,
    String langCode,
  ) {
    return executeTryCatchData(() async {
      final response = await networkServices.post(
        ApiConstants.deactivateAccountEndpoint,
        {},
        headers: {"lang": langCode, "token": token},
      );
      return jsonDecode(response.body) as Map<String, dynamic>;
    });
  }

  @override
  Future<Map<String, dynamic>> verifyAfterLogin(
    String nationalId,
    String code,
    String langCode,
  ) {
    return executeTryCatchData(() async {
      final response = await networkServices.post(
        ApiConstants.verityAfterLoginEndpoint,
        {"national_id": nationalId, "otp": code},
        headers: {"lang": langCode},
      );

      return jsonDecode(response.body) as Map<String, dynamic>;
    });
  }
}
