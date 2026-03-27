import 'package:fpdart/fpdart.dart';
import 'package:hulul/core/constants/api_constants.dart';
import 'package:hulul/core/error_handler/exceptions.dart';
import 'package:hulul/core/helper/try_catch.dart';
import 'package:hulul/core/services/network_services.dart';
import 'package:hulul/features/main/data/models/offer_response.dart';
import 'package:injectable/injectable.dart';
import 'dart:convert';

abstract class OfferRepository {
  Future<Either<AppException, OfferResponse>> getOffers(String langCode);
}

@Injectable(as: OfferRepository)
class OfferRepositoryImpl implements OfferRepository {
  final NetworkServices networkServices;
  OfferRepositoryImpl({required this.networkServices});

  @override
  Future<Either<AppException, OfferResponse>> getOffers(String langCode) {
    return executeTryCatchRepo(() async {
      final response = await networkServices.get(
        ApiConstants.offersEndpoint,
        headers: {
          "Accept": "application/json",
          "lang": langCode,
        },
      );
      return OfferResponse.fromJson(jsonDecode(response.body));
    });
  }
}
