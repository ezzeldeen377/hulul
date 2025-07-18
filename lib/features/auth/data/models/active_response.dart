import 'package:hulul/features/auth/data/models/base_response.dart';

class ActiveResponse extends BaseResponse {
  final OtpData data;

  ActiveResponse({
    required super.success,
    required super.message,
    required this.data,
  });

  factory ActiveResponse.fromJson(Map<String, dynamic> json) {
    return ActiveResponse(
      success: json['success'],
      message: json['message'],
      data: OtpData.fromJson(json['data']),
    );
  }
  @override
  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
      'data': data.toJson(),
    };
  }
}

class OtpData {
  final int otp;

  OtpData({required this.otp});

  factory OtpData.fromJson(Map<String, dynamic> json) {
    return OtpData(
      otp: json['otp'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'otp': otp,
    };
  }
}
