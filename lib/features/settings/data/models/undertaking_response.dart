// To parse this JSON data, do
//
//     final tasksResponse = tasksResponseFromJson(jsonString);

import 'dart:convert';

UndertakingResponse tasksResponseFromJson(String str) => UndertakingResponse.fromJson(json.decode(str));

String tasksResponseToJson(UndertakingResponse data) => json.encode(data.toJson());

class UndertakingResponse  {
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
    }) => 
        UndertakingResponse(
            success: success ?? this.success,
            message: message ?? this.message,
            data: data ?? this.data,
        );

 factory UndertakingResponse.fromJson(Map<String, dynamic> json) {
  final rawData = json['data'];

  List<UndertakingModel>? parsedData;

  if (rawData is List) {
    parsedData = rawData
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
        "data": data != null ? List<dynamic>.from(data!.map((x) => x.toJson())) : null,
    };
}

class UndertakingModel {
    final int id;
    final String fileName;
    final String mimeType;
    final int fileSize;
     String base64Content;
    final DateTime createdAt;
    final DateTime updatedAt;
    final String fileUrl;

    UndertakingModel({
        required this.id,
        required this.fileName,
        required this.mimeType,
        required this.fileSize,
        required this.base64Content,
        required this.createdAt,
        required this.updatedAt,
        required this.fileUrl,
    });

    UndertakingModel copyWith({
        int? id,
        String? fileName,
        String? mimeType,
        int? fileSize,
        String? base64Content,
        DateTime? createdAt,
        DateTime? updatedAt,
        String? fileUrl,
    }) => 
        UndertakingModel(
            id: id ?? this.id,
            fileName: fileName ?? this.fileName,
            mimeType: mimeType ?? this.mimeType,
            fileSize: fileSize ?? this.fileSize,
            base64Content: base64Content ?? this.base64Content,
            createdAt: createdAt ?? this.createdAt,
            updatedAt: updatedAt ?? this.updatedAt,
            fileUrl: fileUrl ?? this.fileUrl,
        );

    factory UndertakingModel.fromJson(Map<String, dynamic> json) => UndertakingModel(
        id: json["id"],
        fileName: json["file_name"],
        mimeType: json["mime_type"],
        fileSize: json["file_size"],
        base64Content: json["base64_content"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
        fileUrl: json["file_url"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "file_name": fileName,
        "mime_type": mimeType,
        "file_size": fileSize,
        "base64_content": base64Content,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
        "file_url": fileUrl,
    };
}
