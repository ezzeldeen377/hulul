import 'package:hulul/features/auth/data/models/base_response.dart';

class UnreadCountResponse extends BaseResponse {
  final int unreadCount;

  UnreadCountResponse({
    required super.success,
    required super.message,
    required this.unreadCount,
  });

  factory UnreadCountResponse.fromJson(Map<String, dynamic> json) {
    return UnreadCountResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      unreadCount: json['data']?['unread_count'] ?? 0,
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      ...super.toJson(),
      'data': {'unread_count': unreadCount},
    };
  }
}
