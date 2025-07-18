import 'package:fpdart/fpdart.dart';
import 'package:hulul/core/error_handler/exceptions.dart';
import 'package:hulul/core/helper/try_catch.dart';
import 'package:hulul/features/settings/data/data_source/settings_data_source.dart';
import 'package:hulul/features/settings/data/models/payment_response.dart';
import 'package:hulul/features/settings/data/models/undertaking_response.dart';
import 'package:injectable/injectable.dart';

abstract class SettingsRepository {
  Future<Either<AppException, UndertakingResponse>> getUnderTakings(
    String token,
    String langCode,
  );
  Future<Either<AppException, PaymentResponse>> getPayments(
    String token,
    String langCode,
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
  Future<Either<AppException, PaymentResponse>> getPayments(String token, String langCode) {
    return executeTryCatchRepo(() async {
      final response=await  _settingsDataSource.getPayments(token, langCode);
      return PaymentResponse.fromJson(response);
    });
  }
}
