import 'package:fpdart/fpdart.dart';
import 'package:hulul/core/error_handler/exceptions.dart';
import 'package:hulul/core/helper/try_catch.dart';
import 'package:hulul/features/main/data/datasources/main_data_source.dart';
import 'package:hulul/features/main/data/models/home_response.dart';
import 'package:hulul/features/main/data/models/master_response.dart';
import 'package:hulul/features/main/data/models/services_response.dart';
import 'package:injectable/injectable.dart';

abstract class MainRepository {
  Future<Either<AppException, MasterResponse>> getMasterData(String langCode);
  Future<Either<AppException, HomeResponse>> getHomeData(
    String token,
    String langCode,
  );
  Future<Either<AppException, ServicesResponse>> getServices(
    String langCode, {
    String? token,
  });
}

@Injectable(as: MainRepository)
class MainRepositoryImpl implements MainRepository {
  final MainDataSource mainDataSource;
  MainRepositoryImpl({required this.mainDataSource});

  @override
  Future<Either<AppException, MasterResponse>> getMasterData(String langCode) {
    return executeTryCatchRepo(() async {
      final response = await mainDataSource.getMasterData(langCode);
      return MasterResponse.fromJson(response);
    });
  }

  @override
  Future<Either<AppException, HomeResponse>> getHomeData(
    String token,
    String langCode,
  ) {
    return executeTryCatchRepo(() async {
      final response = await mainDataSource.getHomeData(token, langCode);
      return HomeResponse.fromJson(response);
    });
  }

  @override
  Future<Either<AppException, ServicesResponse>> getServices(
    String langCode, {
    String? token,
  }) {
    return executeTryCatchRepo(() async {
      final response = await mainDataSource.getServices(langCode, token: token);
      return ServicesResponse.fromJson(response);
    });
  }
}
