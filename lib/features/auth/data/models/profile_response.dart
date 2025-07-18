import 'package:hulul/features/auth/data/models/base_response.dart';
import 'package:hulul/features/auth/data/models/login_response.dart';

class ProfileResponse extends BaseResponse {
  final UserModel data;

  ProfileResponse({
    required super.success,
    required super.message,
    required this.data,
  });

  factory ProfileResponse.fromJson(Map<String, dynamic> json) {
    return ProfileResponse(
      success: json['success'],
      message: json['message'],
      data: UserModel.fromJson(json['data']),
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
