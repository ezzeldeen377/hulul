import 'package:hulul/core/constants/app_strings.dart';
import 'package:hulul/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class Complaint {
  final int id;
  final String ticketNumber;
  final String subjectAr;
  final String descriptionAr;
  final String type;
  final String priority;
  final String status;
  final String createdAt;
  final String? updatedAt;
  final int? satisfactionRating;
  final String? clientFeedback;
  final List<ComplaintAttachment> attachments;
  final List<ComplaintResponse>? responses;

  Complaint({
    required this.id,
    required this.ticketNumber,
    required this.subjectAr,
    required this.descriptionAr,
    required this.type,
    required this.priority,
    required this.status,
    required this.createdAt,
    this.updatedAt,
    this.satisfactionRating,
    this.clientFeedback,
    required this.attachments,
    this.responses,
  });

  factory Complaint.fromJson(Map<String, dynamic> json) {
    return Complaint(
      id: json['id'],
      ticketNumber: json['ticket_number'],
      subjectAr: json['subject_ar'],
      descriptionAr: json['description_ar'],
      type: json['type'],
      priority: json['priority'],
      status: json['status'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      satisfactionRating: json['satisfaction_rating'],
      clientFeedback: json['client_feedback'],
      attachments:
          (json['attachments'] as List?)
              ?.map((e) => ComplaintAttachment.fromJson(e))
              .toList() ??
          [],
      responses:
          (json['responses'] as List?)
              ?.map((e) => ComplaintResponse.fromJson(e))
              .toList(),
    );
  }

  Color get statusColor {
    switch (status.toLowerCase()) {
      case 'open':
        return AppColors.info;
      case 'in_progress':
        return AppColors.orange;
      case 'resolved':
      case 'closed':
        return AppColors.greenSuccess;
      default:
        return AppColors.grey;
    }
  }

  String get statusText {
    // Ideally use localization keys
    switch (status.toLowerCase()) {
      case 'open':
        return AppStrings.instance.languageCode == 'ar' ? 'مفتوحة' : 'Open';
      case 'in_progress':
        return AppStrings.instance.languageCode == 'ar'
            ? 'قيد التنفيذ'
            : 'In Progress';
      case 'resolved':
        return AppStrings.instance.languageCode == 'ar'
            ? 'تم الحل'
            : 'Resolved';
      case 'closed':
        return AppStrings.instance.languageCode == 'ar' ? 'مغلقة' : 'Closed';
      default:
        return status;
    }
  }
}

class ComplaintAttachment {
  final int id;
  final String fileName;
  final String fileUrl;

  ComplaintAttachment({
    required this.id,
    required this.fileName,
    required this.fileUrl,
  });

  factory ComplaintAttachment.fromJson(Map<String, dynamic> json) {
    return ComplaintAttachment(
      id: json['id'],
      fileName: json['file_name'],
      fileUrl: json['file_url'],
    );
  }
}

class ComplaintResponse {
  final int? id;
  final String messageAr;
  final String messageEn;
  final String responseType;
  final String responseTypeText;
  final String createdAt;
  final String responderName;
  final List<ComplaintAttachment> attachments;

  ComplaintResponse({
    this.id,
    required this.messageAr,
    required this.messageEn,
    required this.responseType,
    required this.responseTypeText,
    required this.createdAt,
    required this.responderName,
    required this.attachments,
  });

  factory ComplaintResponse.fromJson(Map<String, dynamic> json) {
    return ComplaintResponse(
      id: json['id'],
      messageAr: json['message_ar'],
      messageEn: json['message_en'],
      responseType: json['response_type'] ?? '',
      responseTypeText: json['response_type_text'] ?? '',
      createdAt: json['created_at'] ?? '',
      responderName: json['responder_name'] ?? '',
      attachments:
          (json['attachments'] as List?)
              ?.map((e) => ComplaintAttachment.fromJson(e))
              .toList() ??
          [],
    );
  }

  String get message =>
      AppStrings.instance.languageCode == 'ar' ? messageAr : messageEn;
}
