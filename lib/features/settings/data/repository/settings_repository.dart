import 'package:fpdart/fpdart.dart';
import 'package:hulul/core/error_handler/exceptions.dart';
import 'package:hulul/core/helper/try_catch.dart';
import 'package:hulul/features/settings/data/data_source/settings_data_source.dart';
import 'package:hulul/features/settings/data/models/payment_response.dart';
import 'package:hulul/features/settings/data/models/undertaking_response.dart';
import 'package:hulul/features/auth/data/models/base_response.dart';
import 'package:hulul/features/settings/data/models/payment_session_response.dart';
import 'package:injectable/injectable.dart';

abstract class SettingsRepository {
  Future<Either<AppException, UndertakingResponse>> getUnderTakings(
    String token,
    String langCode,
  );
  Future<Either<AppException, BaseResponse>> attachUndertakingSignature(
    String token,
    String langCode,
    int taskId,
    int undertakingId,
    List<int> attachmentBytes,
  );
  Future<Either<AppException, BaseResponse>> acceptUndertaking(
    String token,
    String langCode,
    int undertakingId,
  );
  Future<Either<AppException, BaseResponse>> rejectUndertaking(
    String token,
    String langCode,
    int undertakingId,
    String rejectionReason,
  );
  Future<Either<AppException, PaymentResponse>> getPayments(
    String token,
    String langCode,
  );
  Future<Either<AppException, BaseResponse>> deactivateAccount(
    String token,
    String langCode,
  );
  Future<Either<AppException, PaymentSessionResponse>> payInvoice(
    String token,
    String langCode,
    int paymentId,
  );
}

@Injectable(as: SettingsRepository)
class SettingsRepositoryImpl implements SettingsRepository {
  final SettingsDataSource _settingsDataSource;

  SettingsRepositoryImpl(this._settingsDataSource);

  @override
  Future<Either<AppException, UndertakingResponse>> getUnderTakings(
    String token,
    String langCode,
  ) async {
    return executeTryCatchRepo(() async {
      final response = await _settingsDataSource.getUnderTakings(
        token,
        langCode,
      );
      return UndertakingResponse.fromJson(response);
    });
  }

  @override
  Future<Either<AppException, BaseResponse>> attachUndertakingSignature(
    String token,
    String langCode,
    int taskId,
    int undertakingId,
    List<int> attachmentBytes,
  ) async {
    return executeTryCatchRepo(() async {
      final response = await _settingsDataSource.attachUndertakingSignature(
        token,
        langCode,
        taskId,
        undertakingId,
        attachmentBytes,
      );
      return BaseResponse.fromJson(response);
    });
  }

  @override
  Future<Either<AppException, BaseResponse>> acceptUndertaking(
    String token,
    String langCode,
    int undertakingId,
  ) async {
    return executeTryCatchRepo(() async {
      final response = await _settingsDataSource.acceptUndertaking(
        token,
        langCode,
        undertakingId,
      );
      return BaseResponse.fromJson(response);
    });
  }

  @override
  Future<Either<AppException, BaseResponse>> rejectUndertaking(
    String token,
    String langCode,
    int undertakingId,
    String rejectionReason,
  ) async {
    return executeTryCatchRepo(() async {
      final response = await _settingsDataSource.rejectUndertaking(
        token,
        langCode,
        undertakingId,
        rejectionReason,
      );
      return BaseResponse.fromJson(response);
    });
  }

  @override
  Future<Either<AppException, PaymentResponse>> getPayments(
    String token,
    String langCode,
  ) {
    return executeTryCatchRepo(() async {
      final response = await _settingsDataSource.getPayments(token, langCode);
      return PaymentResponse.fromJson(response);
    });
  }

  @override
  Future<Either<AppException, BaseResponse>> deactivateAccount(
    String token,
    String langCode,
  ) {
    return executeTryCatchRepo(() async {
      final response = await _settingsDataSource.deactivateAccount(
        token,
        langCode,
      );
      return BaseResponse.fromJson(response);
    });
  }

  @override
  Future<Either<AppException, PaymentSessionResponse>> payInvoice(
    String token,
    String langCode,
    int paymentId,
  ) {
    return executeTryCatchRepo(() async {
      final response = await _settingsDataSource.payInvoice(
        token,
        langCode,
        paymentId,
      );
      return PaymentSessionResponse.fromJson(response);
    });
  }
}
