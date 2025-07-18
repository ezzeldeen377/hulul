import 'package:hulul/features/auth/data/models/base_response.dart';

enum PaymentStatus {
  paid('paid'),
  unpaid('un-paid');

  final String value;
  const PaymentStatus(this.value);

  factory PaymentStatus.fromString(String value) {
    return PaymentStatus.values.firstWhere(
      (status) => status.value == value,
      orElse: () => PaymentStatus.unpaid,
    );
  }

  @override
  String toString() => value;
}

class PaymentResponse extends BaseResponse {
  final PaymentData data;
  
  PaymentResponse({
    required super.message,
    required super.success,
    required this.data,
  });

  factory PaymentResponse.fromJson(Map<String, dynamic> json) {
    return PaymentResponse(
      message: json['message'] as String? ?? '',
      success: json['success'] as bool? ?? false,
      data: PaymentData.fromJson(json['data'] as Map<String, dynamic>? ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      ...super.toJson(),
      'data': data.toJson(),
    };
  }
}


class PaymentData {
  final double totalPaid;
  final double remainingAmount;
  final List<PaymentModel> paymentHistory;
  PaymentData({
    required this.paymentHistory,
    required this.remainingAmount,
    required this.totalPaid,
  });
  factory PaymentData.fromJson(Map<String, dynamic> json) {
    print(json);
    return PaymentData(
      totalPaid: (json['total_paid'] as num?)?.toDouble() ?? 0.0,
      remainingAmount: (json['remaining_amount'] as num?)?.toDouble() ?? 0.0,
      paymentHistory:
          (json['payment_history'] as List<dynamic>?)
              ?.map((e) => PaymentModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'total_paid': totalPaid,
      'remaining_amount': remainingAmount,
      'payment_history': paymentHistory.map((e) => e.toJson()).toList(),
    };
  }
}

class PaymentModel {
  final String paymentOption;
  final PaymentStatus status;
  final double paidAmount;
  final DateTime paidDate;

  PaymentModel({
    required this.paymentOption,
    required this.status,
    required this.paidAmount,
    required this.paidDate,
  });

  factory PaymentModel.fromJson(Map<String, dynamic> json) {
    return PaymentModel(
      paymentOption: json['payment_option'] as String? ?? '',
      status: PaymentStatus.fromString(json['status'] as String? ?? ''),
      paidAmount: (json['paid_amount'] as num?)?.toDouble() ?? 0.0,
      paidDate:
          DateTime.tryParse(json['paid_date'] as String? ?? '') ??
          DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'payment_option': paymentOption,
      'status': status.toString(),
      'paid_amount': paidAmount,
      'paid_date': paidDate.toIso8601String(),
    };
  }
}
