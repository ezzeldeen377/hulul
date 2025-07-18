import 'package:fpdart/fpdart.dart';
import 'package:hulul/core/error_handler/exceptions.dart';
import 'package:hulul/core/helper/try_catch.dart';
import 'package:hulul/features/main/data/datasources/main_data_source.dart';
import 'package:hulul/features/main/data/models/master_response.dart';
import 'package:injectable/injectable.dart';

abstract class MainRepository {
  Future<Either<AppException, MasterResponse>> getMasterData(String langCode);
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
}