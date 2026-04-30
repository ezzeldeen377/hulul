// To parse this JSON data, do
//
//     final tasksResponse = tasksResponseFromJson(jsonString);

import 'dart:convert';

UndertakingResponse tasksResponseFromJson(String str) =>
    UndertakingResponse.fromJson(json.decode(str));

String tasksResponseToJson(UndertakingResponse data) =>
    json.encode(data.toJson());

class UndertakingResponse {
  final bool success;
  final String message;
  final List<UndertakingModel>? data;

  UndertakingResponse({
    required this.success,
    required this.message,
    this.data,
  });

  UndertakingResponse copyWith({
    bool? success,
    String? message,
    List<UndertakingModel>? data,
  }) => UndertakingResponse(
    success: success ?? this.success,
    message: message ?? this.message,
    data: data ?? this.data,
  );

  factory UndertakingResponse.fromJson(Map<String, dynamic> json) {
    final rawData = json['data'];

    List<UndertakingModel>? parsedData;

    if (rawData is List) {
      parsedData =
          rawData
              .where((e) => e is Map<String, dynamic>) // safeguard
              .map((e) => UndertakingModel.fromJson(e))
              .toList();
    }

    return UndertakingResponse(
      success: json["success"] ?? false,
      message: json["message"] ?? '',
      data: parsedData,
    );
  }

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": message,
    "data":
        data != null ? List<dynamic>.from(data!.map((x) => x.toJson())) : null,
  };
}

class UndertakingModel {
  final int id;
  final int? taskId;
  final String? status;
  final String? pdfView;
  final String? pdfDownload;

  UndertakingModel({
    required this.id,
    this.taskId,
    this.status,
    this.pdfView,
    this.pdfDownload,
  });

  UndertakingModel copyWith({
    int? id,
    int? taskId,
    String? status,
    String? pdfView,
    String? pdfDownload,
  }) => UndertakingModel(
    id: id ?? this.id,
    taskId: taskId ?? this.taskId,
    status: status ?? this.status,
    pdfView: pdfView ?? this.pdfView,
    pdfDownload: pdfDownload ?? this.pdfDownload,
  );

  factory UndertakingModel.fromJson(Map<String, dynamic> json) =>
      UndertakingModel(
        id: json["id"],
        taskId: json["task_id"],
        status: json["status"],
        pdfView: json["pdf_view"],
        pdfDownload: json["pdf_download"],
      );

  Map<String, dynamic> toJson() => {
    "id": id,
    "task_id": taskId,
    "status": status,
    "pdf_view": pdfView,
    "pdf_download": pdfDownload,
  };
}
