class PaymentSessionResponse {
  final bool success;
  final String message;
  final PaymentSessionData data;

  PaymentSessionResponse({
    required this.success,
    required this.message,
    required this.data,
  });

  factory PaymentSessionResponse.fromJson(Map<String, dynamic> json) =>
      PaymentSessionResponse(
        success: json["success"],
        message: json["message"],
        data: PaymentSessionData.fromJson(json["data"]),
      );
}

class PaymentSessionData {
  final String clientSecret;
  final String checkoutUrl;
  final String intentionId;

  PaymentSessionData({
    required this.clientSecret,
    required this.checkoutUrl,
    required this.intentionId,
  });

  factory PaymentSessionData.fromJson(Map<String, dynamic> json) =>
      PaymentSessionData(
        clientSecret: json["client_secret"] ?? "",
        checkoutUrl: json["checkout_url"] ?? "",
        intentionId: json["intention_id"] ?? "",
      );
}
