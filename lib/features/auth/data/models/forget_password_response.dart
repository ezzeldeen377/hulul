import 'package:hulul/features/auth/data/models/base_response.dart';

class ForgetPasswordResponse extends BaseResponse {
  final ForgetPasswordData data;

  ForgetPasswordResponse({
    required super.success,
    required super.message,
    required this.data,
  });

  factory ForgetPasswordResponse.fromJson(Map<String, dynamic> json) {
    return ForgetPasswordResponse(
      success: json['success'],
      message: json['message'],
      data: ForgetPasswordData.fromJson(json['data']),
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      ...super.toJson(),
      'data': data.toJson(),
    };
  }
}


class ForgetPasswordData {
  final String token;
  final int otp;

  ForgetPasswordData({
    required this.token,
    required this.otp,
  });

  factory ForgetPasswordData.fromJson(Map<String, dynamic> json) {
    return ForgetPasswordData(
      token: json['token'],
      otp: json['otp'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'token': token,
      'otp': otp,
    };
  }
}
