import 'package:fpdart/fpdart.dart';
import 'package:hulul/core/error_handler/exceptions.dart';
import 'package:hulul/core/helper/try_catch.dart';
import 'package:hulul/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:hulul/features/auth/data/models/active_response.dart';
import 'package:hulul/features/auth/data/models/base_response.dart';
import 'package:hulul/features/auth/data/models/forget_password_response.dart';
import 'package:hulul/features/auth/data/models/login_response.dart';
import 'package:hulul/features/auth/data/models/profile_response.dart';
import 'package:image_picker/image_picker.dart';
import 'package:injectable/injectable.dart';

abstract class AuthRepository {
  Future<Either<AppException, ActiveResponse>> activeAccount(
    String nationalId,
    String langCode,
  );
  Future<Either<AppException, ForgetPasswordResponse>> forgetPassword(
    String nationalId,
    String langCode,
  );
  Future<Either<AppException, BaseResponse>> verifyCode(
    String nationalId,
    String code,
    String langCode,
  );
  Future<Either<AppException, BaseResponse>> createPassword(
    String nationalId,
    String password,
    String langCode,
  );
  Future<Either<AppException, LoginResponse>> login(
    String nationalId,
    String password,
    bool rememberMe,
    String langCode,
  );
  Future<Either<AppException, BaseResponse>> changePassword(
    String currentPassword,
    String newPassword,
    String confirmPassword,
    String token,
  );
  Future<Either<AppException, BaseResponse>> logout(String token);
  Future<Either<AppException, ProfileResponse>> getUser(
    String token,
    String langCode,
  );
  Future<Either<AppException, ProfileResponse>> updateProfile(
    String token,
    UserModel user,
    String langCode,
    XFile? image,
  );
  Future<Either<AppException, BaseResponse>> updateFcmToken(
    String token,
    String fcmToken,
    String langCode,
  );
  Future<Either<AppException, BaseResponse>> deactivateAccount(
    String token,
    String langCode,
  );
  Future<Either<AppException, LoginResponse>> verifyAfterLogin(
    String nationalId,
    String code,
    String langCode,
  );
}

@Injectable(as: AuthRepository)
class AuthRepositoryImpl extends AuthRepository {
  final AuthRemoteDataSource dataSource;
  AuthRepositoryImpl({required this.dataSource});
  @override
  Future<Either<AppException, ActiveResponse>> activeAccount(
    String nationalId,
    String langCode,
  ) {
    return executeTryCatchRepo(() async {
      final response = await dataSource.activeAccount(nationalId, langCode);
      return ActiveResponse.fromJson(response);
    });
  }

  @override
  Future<Either<AppException, BaseResponse>> verifyCode(
    String nationalId,
    String code,
    String langCode,
  ) async {
    return await executeTryCatchRepo(() async {
      final response = await dataSource.verifyCode(nationalId, code, langCode);
      return BaseResponse.fromJson(response);
    });
  }

  @override
  Future<Either<AppException, BaseResponse>> createPassword(
    String nationalId,
    String password,
    String langCode,
  ) {
    return executeTryCatchRepo(() async {
      final response = await dataSource.createPassword(
        nationalId,
        password,
        langCode,
      );
      return BaseResponse.fromJson(response);
    });
  }

  @override
  Future<Either<AppException, LoginResponse>> login(
    String nationalId,
    String password,
    bool rememberMe,
    String langCode,
  ) {
    return executeTryCatchRepo(() async {
      final response = await dataSource.login(
        nationalId,
        password,
        rememberMe,
        langCode,
      );
      return LoginResponse.fromJson(response);
    });
  }

  @override
  Future<Either<AppException, ForgetPasswordResponse>> forgetPassword(
    String nationalId,
    String langCode,
  ) {
    return executeTryCatchRepo(() async {
      final response = await dataSource.forgetPassword(nationalId, langCode);
      return ForgetPasswordResponse.fromJson(response);
    });
  }

  @override
  Future<Either<AppException, ProfileResponse>> getUser(
    String token,
    String langCode,
  ) async {
    return executeTryCatchRepo(() async {
      final response = await dataSource.getUser(token, langCode);
      return ProfileResponse.fromJson(response);
    });
  }

  @override
  Future<Either<AppException, ProfileResponse>> updateProfile(
    String token,
    UserModel user,
    String langCode,
    XFile? image,
  ) {
    return executeTryCatchRepo(() async {
      final response = await dataSource.updateProfile(
        token,
        user,
        langCode,
        image,
      );
      return ProfileResponse.fromJson(response);
    });
  }

  @override
  Future<Either<AppException, BaseResponse>> logout(String token) {
    return executeTryCatchRepo(() async {
      final response = await dataSource.logout(token);
      return BaseResponse.fromJson(response);
    });
  }

  @override
  Future<Either<AppException, BaseResponse>> changePassword(
    String currentPassword,
    String newPassword,
    String confirmPassword,
    String token,
  ) {
    return executeTryCatchRepo(() async {
      final response = await dataSource.changePassword(
        currentPassword,
        newPassword,
        confirmPassword,
        token,
      );
      return BaseResponse.fromJson(response);
    });
  }

  @override
  Future<Either<AppException, BaseResponse>> updateFcmToken(
    String token,
    String fcmToken,
    String langCode,
  ) {
    return executeTryCatchRepo(() async {
      final response = await dataSource.updateFcmToken(
        token,
        fcmToken,
        langCode,
      );
      return BaseResponse.fromJson(response);
    });
  }

  @override
  Future<Either<AppException, BaseResponse>> deactivateAccount(
    String token,
    String langCode,
  ) {
    return executeTryCatchRepo(() async {
      final response = await dataSource.deactivateAccount(
        token,
        langCode,
      );
      return BaseResponse.fromJson(response);
    });
  }

  @override
  Future<Either<AppException, LoginResponse>> verifyAfterLogin(
    String nationalId,
    String code,
    String langCode,
  ) {
    return executeTryCatchRepo(() async {
      final response = await dataSource.verifyAfterLogin(
        nationalId,
        code,
        langCode,
      );
      return LoginResponse.fromJson(response);
    });
  }
}
