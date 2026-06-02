import 'package:hulul/features/auth/data/models/base_response.dart';
import 'package:hulul/features/orders/data/models/tasks_response.dart';

class OtpChannels {
  final bool email;
  final bool whatsapp;

  const OtpChannels({required this.email, required this.whatsapp});

  factory OtpChannels.fromJson(Map<String, dynamic> json) {
    return OtpChannels(
      email: json['email'] ?? false,
      whatsapp: json['whatsapp'] ?? false,
    );
  }
}

class LoginResponse extends BaseResponse {
  final UserModel? data;
  final String? token;
  final bool requiresOtp;
  final OtpChannels? channels;

  LoginResponse({
    required super.success,
    required super.message,
    this.data,
    this.token,
    this.requiresOtp = false,
    this.channels,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    final requiresOtp = json['requires_otp'] == true;
    return LoginResponse(
      success: json['success'],
      message: json['message'],
      requiresOtp: requiresOtp,
      channels:
          (json['data'] is Map && json['data']['channels'] != null)
              ? OtpChannels.fromJson(json['data']['channels'])
              : null,
      data:
          (!requiresOtp && json['data'] is Map && json['data']['id'] != null)
              ? UserModel.fromJson(json['data'])
              : null,
      token: json['token'],
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      ...super.toJson(),
      'data': data?.toJson(),
      'token': token,
      'requires_otp': requiresOtp,
    };
  }
}

class UserModel {
  int id;
  final String nationalId;
  final String name;
  final String? email;
  final String phone;
  final String? phone2;
  final String companyName;
  final String type;
  final String? profilePhoto;
  final bool isSub;
  final Contract contract;
  final List<Building>? buildings;

  UserModel({
    required this.id,
    required this.nationalId,
    required this.name,
    this.email,
    required this.phone,
    this.phone2,
    required this.companyName,
    required this.type,
    required this.contract,
    required this.buildings,
    this.profilePhoto,
    required this.isSub,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id:
          json['id'] is String
              ? int.tryParse(json['id']) ?? 0
              : json['id'] ?? 0,
      nationalId: json['national_id'] ?? '',
      name: json['name'] ?? "",
      email: json['email'],
      phone: json['phone'] ?? "",
      phone2: json['phone2'],
      companyName: json['company_name'] ?? "",
      type: json['type'] ?? "",
      profilePhoto: json['profile_photo'],
      isSub: json['is_sub'] ?? false,
      contract: Contract.fromJson(json['contract'] ?? {}),
      buildings:
          json["buildings"] == null
              ? []
              : List<Building>.from(
                json["buildings"].map((x) => Building.fromJson(x)),
              ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'national_id': nationalId,
      'name': name,
      'email': email,
      'phone': phone,
      'phone2': phone2,
      'company_name': companyName,
      'type': type,
      'profile_photo': profilePhoto,
      'is_sub': isSub,
      'contract': contract.toJson(),
      'buildings':
          buildings == null
              ? []
              : List<dynamic>.from(buildings!.map((x) => x.toJson())),
    };
  }

  UserModel copyWith({
    int? id,
    String? nationalId,
    String? name,
    String? email,
    String? phone,
    String? phone2,
    String? companyName,
    String? type,
    String? profilePhoto,
    bool? isSub,
    Contract? contract,
    List<Building>? buildings,
  }) {
    return UserModel(
      id: id ?? this.id,
      nationalId: nationalId ?? this.nationalId,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      phone2: phone2 ?? this.phone2,
      companyName: companyName ?? this.companyName,
      type: type ?? this.type,
      profilePhoto: profilePhoto ?? this.profilePhoto,
      isSub: isSub ?? this.isSub,
      contract: contract ?? this.contract,
      buildings: buildings ?? this.buildings,
    );
  }

  @override
  String toString() {
    return 'UserModel(id: $id, nationalId: $nationalId, name: $name, email: $email, phone: $phone, phone2: $phone2, companyName: $companyName, type: $type, profilePhoto: $profilePhoto, isSub: $isSub, contract: $contract, buildings: $buildings)';
  }
}

class Contract {
  final int id;
  final String contractNumber;
  final String? contractType;
  final DateTime? startAt;
  final DateTime? endAt;
  final int unitPrice;
  final int totalPrice;
  final String paymentFrequency;
  final int numberOfPayments;
  final double onePaymentCost;
  final String status;
  final int contractDurationMonths;
  final int monthsBetweenPayments;
  final DateTime? nextPaymentDate;
  final String? pdfDownloadUrl;

  Contract({
    required this.id,
    required this.contractNumber,
    this.contractType,
    required this.startAt,
    required this.endAt,
    required this.unitPrice,
    required this.totalPrice,
    required this.paymentFrequency,
    required this.numberOfPayments,
    required this.onePaymentCost,
    required this.status,
    required this.contractDurationMonths,
    required this.monthsBetweenPayments,
    required this.nextPaymentDate,
    this.pdfDownloadUrl,
  });

  Contract copyWith({
    int? id,
    String? contractNumber,
    String? contractType,
    DateTime? startAt,
    DateTime? endAt,
    int? unitPrice,
    int? totalPrice,
    String? paymentFrequency,
    int? numberOfPayments,
    double? onePaymentCost,
    String? status,
    int? contractDurationMonths,
    int? monthsBetweenPayments,
    DateTime? nextPaymentDate,
    String? pdfDownloadUrl,
  }) => Contract(
    id: id ?? this.id,
    contractNumber: contractNumber ?? this.contractNumber,
    contractType: contractType ?? this.contractType,
    startAt: startAt ?? this.startAt,
    endAt: endAt ?? this.endAt,
    unitPrice: unitPrice ?? this.unitPrice,
    totalPrice: totalPrice ?? this.totalPrice,
    paymentFrequency: paymentFrequency ?? this.paymentFrequency,
    numberOfPayments: numberOfPayments ?? this.numberOfPayments,
    onePaymentCost: onePaymentCost ?? this.onePaymentCost,
    status: status ?? this.status,
    contractDurationMonths:
        contractDurationMonths ?? this.contractDurationMonths,
    monthsBetweenPayments: monthsBetweenPayments ?? this.monthsBetweenPayments,
    nextPaymentDate: nextPaymentDate ?? this.nextPaymentDate,
    pdfDownloadUrl: pdfDownloadUrl ?? this.pdfDownloadUrl,
  );

  factory Contract.fromJson(Map<String, dynamic> json) => Contract(
    id: json["id"] ?? 0,
    contractNumber: json["contract_number"] ?? "",
    contractType: json["contract_type"],
    startAt: json["start_at"] == null ? null : DateTime.parse(json["start_at"]),
    endAt: json["end_at"] == null ? null : DateTime.parse(json["end_at"]),
    unitPrice: json["unit_price"] ?? 0,
    totalPrice: json["total_price"] ?? 0,
    paymentFrequency: json["payment_frequency"] ?? "",
    numberOfPayments: json["number_of_payments"] ?? 0,
    onePaymentCost: (json["one_payment_cost"] ?? 0).toDouble(),
    status: json["status"] ?? "",
    contractDurationMonths: json["contract_duration_months"] ?? 0,
    monthsBetweenPayments: json["months_between_payments"] ?? 0,
    nextPaymentDate:
        json["next_payment_date"] == null
            ? null
            : DateTime.parse(json["next_payment_date"]),
    pdfDownloadUrl: json["pdf_download_url"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "contract_number": contractNumber,
    "contract_type": contractType,
    "start_at": startAt?.toIso8601String(),
    "end_at": endAt?.toIso8601String(),
    "unit_price": unitPrice,
    "total_price": totalPrice,
    "payment_frequency": paymentFrequency,
    "number_of_payments": numberOfPayments,
    "one_payment_cost": onePaymentCost,
    "status": status,
    "contract_duration_months": contractDurationMonths,
    "months_between_payments": monthsBetweenPayments,
    "next_payment_date":
        nextPaymentDate == null
            ? null
            : "${nextPaymentDate!.year.toString().padLeft(4, '0')}-${nextPaymentDate!.month.toString().padLeft(2, '0')}-${nextPaymentDate!.day.toString().padLeft(2, '0')}",
    "pdf_download_url": pdfDownloadUrl,
  };

  @override
  String toString() {
    return 'Contract(id: $id, contractNumber: $contractNumber, contractType: $contractType, startAt: $startAt, endAt: $endAt, unitPrice: $unitPrice, totalPrice: $totalPrice, paymentFrequency: $paymentFrequency, numberOfPayments: $numberOfPayments, onePaymentCost: $onePaymentCost, status: $status, contractDurationMonths: $contractDurationMonths, monthsBetweenPayments: $monthsBetweenPayments, nextPaymentDate: $nextPaymentDate)';
  }
}
