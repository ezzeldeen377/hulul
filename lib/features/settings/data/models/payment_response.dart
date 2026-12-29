import 'package:hulul/features/auth/data/models/base_response.dart';

enum PaymentStatus {
  paid('paid'),
  unpaid('unpaid');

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
      totalPaid: double.tryParse(json['total_paid']?.toString() ?? '') ?? 0.0,
      remainingAmount:
          double.tryParse(json['remaining_amount']?.toString() ?? '') ?? 0.0,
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
  final int id;
  final int paymentNumber;
  final String dueDate;
  final double paymentAmount;
  final double paidAmount;
  final double remainingAmount;
  final PaymentStatus status;
  final String paymentOption;
  final String? paidAt;
  final DateTime paidDate;
  final String? notes;

  PaymentModel({
    required this.id,
    required this.paymentNumber,
    required this.dueDate,
    required this.paymentAmount,
    required this.paidAmount,
    required this.remainingAmount,
    required this.status,
    required this.paymentOption,
    this.paidAt,
    required this.paidDate,
    this.notes,
  });

  factory PaymentModel.fromJson(Map<String, dynamic> json) {
    return PaymentModel(
      id: json['id'] as int? ?? 0,
      paymentNumber: json['payment_number'] as int? ?? 0,
      dueDate: json['due_date'] as String? ?? '',
      paymentAmount:
          double.tryParse(json['payment_amount']?.toString() ?? '') ?? 0.0,
      paidAmount: double.tryParse(json['paid_amount']?.toString() ?? '') ?? 0.0,
      remainingAmount:
          double.tryParse(json['remaining_amount']?.toString() ?? '') ?? 0.0,
      status: PaymentStatus.fromString(json['status'] as String? ?? ''),
      paymentOption: json['payment_option'] as String? ?? '',
      paidAt: json['paid_at'] as String?,
      paidDate:
          DateTime.tryParse(json['paid_date'] as String? ?? '') ??
          DateTime.now(),
      notes: json['notes'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'payment_number': paymentNumber,
      'due_date': dueDate,
      'payment_amount': paymentAmount,
      'paid_amount': paidAmount,
      'remaining_amount': remainingAmount,
      'status': status.value,
      'payment_option': paymentOption,
      'paid_at': paidAt,
      'paid_date': paidDate.toIso8601String(),
      'notes': notes,
    };
  }
}
