import 'package:hulul/features/auth/data/models/base_response.dart';
import 'package:hulul/features/orders/data/models/tasks_response.dart';

class ReviewResponse extends BaseResponse {
  final TaskItem data;

  ReviewResponse({
    required super.message, 
    required super.success,
    required this.data,
  });

  factory ReviewResponse.fromJson(Map<String, dynamic> json) {
    return ReviewResponse(
      message: json['message'] as String,
      success: json['success'] as bool,
      data: TaskItem.fromJson(json['data'] as Map<String, dynamic>),
    );
  }
@override
  Map<String, dynamic> toJson() {
    return {
      'message': message,
      'success': success,
      'data': data.toJson(),
    };
  }
@override
String toString() {
  return 'ReviewResponse{message: $message, success: $success, data: $data}';
}

}
