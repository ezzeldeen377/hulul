import 'package:hulul/features/main/data/models/offer_model.dart';

class OfferResponse {
  final bool success;
  final String message;
  final List<OfferModel> data;

  OfferResponse({
    required this.success,
    required this.message,
    required this.data,
  });

  factory OfferResponse.fromJson(Map<String, dynamic> json) => OfferResponse(
        success: json["success"] ?? false,
        message: json["message"] ?? "",
        data: json["data"] == null
            ? []
            : List<OfferModel>.from(
                json["data"].map((x) => OfferModel.fromJson(x)),
              ),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
      };
}
