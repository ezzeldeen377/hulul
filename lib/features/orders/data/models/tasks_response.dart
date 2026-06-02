// To parse this JSON data, do
//
//     final tasksResponse = tasksResponseFromJson(jsonString);

import 'dart:convert';

import 'package:hulul/core/constants/app_strings.dart';
import 'package:hulul/features/auth/data/models/login_response.dart';
import 'package:hulul/features/main/data/models/master_response.dart';
import 'package:hulul/features/settings/data/models/undertaking_response.dart';

TasksResponse tasksResponseFromJson(String str) =>
    TasksResponse.fromJson(json.decode(str));

String tasksResponseToJson(TasksResponse data) => json.encode(data.toJson());

class TasksResponse {
  bool success;
  String message;
  List<TaskItem> data;

  TasksResponse({
    required this.success,
    required this.message,
    required this.data,
  });

  factory TasksResponse.fromJson(Map<String, dynamic> json) => TasksResponse(
    success: json["success"],
    message: json["message"],
    data: List<TaskItem>.from(json["data"].map((x) => TaskItem.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": message,
    "data": List<dynamic>.from(data.map((x) => x.toJson())),
  };

  TasksResponse copyWith({
    bool? success,
    String? message,
    List<TaskItem>? data,
  }) {
    return TasksResponse(
      success: success ?? this.success,
      message: message ?? this.message,
      data: data ?? this.data,
    );
  }

  @override
  String toString() {
    return '''TasksResponse(
    success: $success,
    message: $message,
    data: $data
  )''';
  }
}

extension TaskItemExtension on TaskItem {
  bool get isPending => status == TaskStatus.pending;
  bool get isWaiting => status == TaskStatus.waiting;
  bool get isOnTheWay => status == TaskStatus.onTheWay;
  bool get isArrived => status == TaskStatus.arrived;
  bool get isInProgress => status == TaskStatus.inProgress;
  bool get isCompleted => status == TaskStatus.completed;
  bool get isOnHold => status == TaskStatus.onHold;
  bool get isCancelled => status == TaskStatus.cancelled;
  bool get isLate => status == TaskStatus.late;
}

class TaskItem {
  final int id;
  final String title;
  final String details;
  final String assignDate;
  final DateTime startDate;
  final String startTime;
  final String endTime;
  final DateTime dueDate;
  final String completedAt;
  final String priority;
  final TaskStatus status;
  final String completeStatus;
  final int progress;
  final double rating;
  final int estimatedHours;
  final int estimatedMinites;
  final int actualHours;
  final UserModel client;
  final String taskClass;
  final Service type;
  final Building building;
  final List<Attachment> attachmentsBefore;
  final List<Attachment> attachmentsAfter;
  final List<TaskUndertaking> undertakings;
  final String creator;
  final List<TaskUser> users;
  final DateTime createdAt;
  final DateTime updatedAt;
  final List<ManualReport> manualReports;

  TaskItem({
    required this.id,
    required this.title,
    required this.details,
    required this.assignDate,
    required this.startDate,
    required this.startTime,
    required this.endTime,
    required this.dueDate,
    required this.completedAt,
    required this.priority,
    required this.status,
    required this.completeStatus,
    required this.progress,
    required this.rating,
    required this.estimatedHours,
    required this.estimatedMinites,
    required this.actualHours,
    required this.client,
    required this.taskClass,
    required this.type,
    required this.building,
    required this.attachmentsBefore,
    required this.attachmentsAfter,
    required this.undertakings,
    required this.creator,
    required this.users,
    required this.createdAt,
    required this.updatedAt,
    required this.manualReports,
  });

  // Static fake data object
  static TaskItem get fake => TaskItem(
    id: 1,
    title: "Fix Air Conditioning",
    details: "AC unit needs maintenance and filter replacement",
    assignDate: "2024-03-20",
    startDate: DateTime.now(),
    startTime: "09:00",
    endTime: "11:00",
    dueDate: DateTime.now().add(const Duration(days: 2)),
    completedAt: "",
    priority: "High",
    status: TaskStatus.pending,
    completeStatus: "Not Started",
    progress: 0,
    rating: 0.0,
    estimatedHours: 2,
    estimatedMinites: 30,
    actualHours: 0,
    client: UserModel.fromJson({
      "id": 1,
      "name": "John Doe",
      "email": "john@example.com",
      "phone": "+1234567890",
    }),
    taskClass: "Maintenance",
    type: Service.fromJson({
      "id": 1,
      "name": "AC Repair",
      "description": "Air conditioning repair service",
    }),
    building: Building(
      id: 1,
      buildingType: "Residential",
      address: "123 Main St",
      latitude: 24.7136,
      longitude: 46.6753,
      buildingCount: 1,
      unitsCount: 10,
      hasElevator: true,
      hasMaintanaceComp: true,
      contractExpireDate: DateTime.now().add(const Duration(days: 365)),
    ),
    attachmentsBefore: [],
    attachmentsAfter: [],
    undertakings: [],
    creator: "Admin",
    users: [],
    createdAt: DateTime.now(),
    updatedAt: DateTime.now(),
    manualReports: [],
  );

  TaskItem copyWith({
    int? id,
    String? title,
    String? details,
    String? assignDate,
    DateTime? startDate,
    String? startTime,
    String? endTime,
    DateTime? dueDate,
    String? completedAt,
    String? priority,
    TaskStatus? status,
    String? completeStatus,
    int? progress,
    double? rating,
    int? estimatedHours,
    int? estimatedMinites,
    int? actualHours,
    UserModel? client,
    String? taskClass,
    Service? type,
    Building? building,
    List<Attachment>? attachmentsBefore,
    List<Attachment>? attachmentsAfter,
    List<TaskUndertaking>? undertakings,
    String? creator,
    List<TaskUser>? users,
    DateTime? createdAt,
    DateTime? updatedAt,
    List<ManualReport>? manualReports,
  }) => TaskItem(
    id: id ?? this.id,
    title: title ?? this.title,
    details: details ?? this.details,
    assignDate: assignDate ?? this.assignDate,
    startDate: startDate ?? this.startDate,
    startTime: startTime ?? this.startTime,
    endTime: endTime ?? this.endTime,
    dueDate: dueDate ?? this.dueDate,
    completedAt: completedAt ?? this.completedAt,
    priority: priority ?? this.priority,
    status: status ?? this.status,
    completeStatus: completeStatus ?? this.completeStatus,
    progress: progress ?? this.progress,
    rating: rating ?? this.rating,
    estimatedHours: estimatedHours ?? this.estimatedHours,
    estimatedMinites: estimatedMinites ?? this.estimatedMinites,
    actualHours: actualHours ?? this.actualHours,
    client: client ?? this.client,
    taskClass: taskClass ?? this.taskClass,
    type: type ?? this.type,
    building: building ?? this.building,
    attachmentsBefore: attachmentsBefore ?? this.attachmentsBefore,
    attachmentsAfter: attachmentsAfter ?? this.attachmentsAfter,
    undertakings: undertakings ?? this.undertakings,
    creator: creator ?? this.creator,
    users: users ?? this.users,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    manualReports: manualReports ?? this.manualReports,
  );

  factory TaskItem.fromJson(Map<String, dynamic> json) {
    print(
      "test ${json["status"]} ${TaskStatus.values.firstWhere(
        (e) => e.title == (json["status"]),
        orElse: () => TaskStatus.pending,
      )}",
    );
    return TaskItem(
      id: json["id"] ?? 0,
      title: json["title"] ?? '',
      details: json["details"] ?? '',
      assignDate: json["assign_date"] ?? '',
      startDate:
          json["start_date"] != null
              ? DateTime.parse(json["start_date"])
              : DateTime.now(),
      startTime: json["start_time"] ?? '',
      endTime: json["end_time"] ?? '',
      dueDate:
          json["due_date"] != null
              ? DateTime.parse(json["due_date"])
              : DateTime.now(),
      completedAt: json["completed_at"] ?? '',
      priority: json["priority"] ?? '',
      status: TaskStatus.values.firstWhere(
        (e) => e.title == (json["status"]),
        orElse: () => TaskStatus.pending,
      ),
      completeStatus: json["complete_status"] ?? '',
      progress: json["progress"] ?? 0,
      rating: (json["rating"] ?? 0).toDouble(),
      estimatedHours: json["estimated_hours"] ?? 0,
      estimatedMinites: json["estimated_minites"] ?? 0,
      actualHours: json["actual_hours"] ?? 0,
      client: UserModel.fromJson(json["client"] ?? {}),
      taskClass: json["task_class"] ?? '',
      type: Service.fromJson(json["type"] ?? {}),
      building: Building.fromJson(json["building"] ?? {}),
      attachmentsBefore: List<Attachment>.from(
        (json["attachments_before"] ?? []).map((x) => Attachment.fromJson(x)),
      ),
      attachmentsAfter: List<Attachment>.from(
        (json["attachments_after"] ?? []).map((x) => Attachment.fromJson(x)),
      ),
      undertakings: List<TaskUndertaking>.from(
        (json["undertakings"] ?? []).map((x) => TaskUndertaking.fromJson(x)),
      ),
      creator: json["creator"] ?? '',
      users: List<TaskUser>.from(
        (json["users"] ?? []).map((x) => TaskUser.fromJson(x)),
      ),
      createdAt:
          json["created_at"] != null
              ? DateTime.parse(json["created_at"])
              : DateTime.now(),
      updatedAt:
          json["updated_at"] != null
              ? DateTime.parse(json["updated_at"])
              : DateTime.now(),
      manualReports: List<ManualReport>.from(
        (json["manual_reports"] ?? []).map((x) => ManualReport.fromJson(x)),
      ),
    );
  }
  Map<String, dynamic> toJson() => {
    "id": id,
    "title": title,
    "details": details,
    "assign_date": assignDate,
    "start_date":
        "${startDate.year.toString().padLeft(4, '0')}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')}",
    "start_time": startTime,
    "end_time": endTime,
    "due_date": dueDate.toIso8601String(),
    "completed_at": completedAt,
    "priority": priority,
    "status": status.title,
    "complete_status": completeStatus,
    "progress": progress,
    "rating": rating,
    "estimated_hours": estimatedHours,
    "estimated_minites": estimatedMinites,
    "actual_hours": actualHours,
    "client": client.toJson(),
    "task_class": taskClass,
    "type": type.toJson(),
    "building": building.toJson(),
    "attachments_before": List<dynamic>.from(
      attachmentsBefore.map((x) => x.toJson()),
    ),
    "attachments_after": List<dynamic>.from(
      attachmentsAfter.map((x) => x.toJson()),
    ),
    "undertakings": List<dynamic>.from(undertakings.map((x) => x.toJson())),
    "creator": creator,
    "users": List<dynamic>.from(users.map((x) => x.toJson())),
    "created_at": createdAt.toIso8601String(),
    "updated_at": updatedAt.toIso8601String(),
    "manual_reports": List<dynamic>.from(manualReports.map((x) => x.toJson())),
  };
}

class Attachment {
  int? id;
  String? fileName;
  String? mimeType;
  int? fileSize;
  String? base64Content;
  String? createdAt;
  String? updatedAt;
  String? fileUrl;

  Attachment({
    this.id,
    this.fileName,
    this.mimeType,
    this.fileSize,
    this.base64Content,
    this.createdAt,
    this.updatedAt,
    this.fileUrl,
  });

  Attachment.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    fileName = json['file_name'];
    mimeType = json['mime_type'];
    fileSize = json['file_size'];
    base64Content = json['base64_content'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    fileUrl = json['file_url'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['file_name'] = this.fileName;
    data['mime_type'] = this.mimeType;
    data['file_size'] = this.fileSize;
    data['base64_content'] = this.base64Content;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['file_url'] = this.fileUrl;
    return data;
  }
}

class Building {
  int id;
  String? buildingName;
  String buildingType;
  String address;
  String? city;
  String? district;
  double latitude;
  double longitude;
  int buildingCount;
  int unitsCount;
  bool hasElevator;
  bool hasMaintanaceComp;
  DateTime? contractExpireDate;

  Building({
    required this.id,
    this.buildingName,
    required this.buildingType,
    required this.address,
    this.city,
    this.district,
    required this.latitude,
    required this.longitude,
    required this.buildingCount,
    required this.unitsCount,
    required this.hasElevator,
    required this.hasMaintanaceComp,
    required this.contractExpireDate,
  });

  factory Building.fromJson(Map<String, dynamic> json) => Building(
    id: json["id"],
    buildingName: json["building_name"],
    buildingType: json["building_type"] ?? "",
    address: json["address"] ?? '',
    city: json["city"],
    district: json["district"],
    latitude: (json["latitude"] ?? 0).toDouble(),
    longitude: (json["longitude"] ?? 0).toDouble(),
    buildingCount: json["building_count"] ?? 0,
    unitsCount: json["units_count"] ?? 0,
    hasElevator: json["has_elevator"] ?? false,
    hasMaintanaceComp: json["has_maintanace_comp"] ?? false,
    contractExpireDate:
        json["contract_expire_date"] == null
            ? null
            : DateTime.parse(json["contract_expire_date"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "building_name": buildingName,
    "building_type": buildingType,
    "address": address,
    "city": city,
    "district": district,
    "latitude": latitude,
    "longitude": longitude,
    "building_count": buildingCount,
    "units_count": unitsCount,
    "has_elevator": hasElevator,
    "has_maintanace_comp": hasMaintanaceComp,
    "contract_expire_date":
        contractExpireDate == null
            ? null
            : "${contractExpireDate!.year.toString().padLeft(4, '0')}-${contractExpireDate!.month.toString().padLeft(2, '0')}-${contractExpireDate!.day.toString().padLeft(2, '0')}",
  };

  Building copyWith({
    int? id,
    String? buildingName,
    String? buildingType,
    String? address,
    String? city,
    String? district,
    double? latitude,
    double? longitude,
    int? buildingCount,
    int? unitsCount,
    bool? hasElevator,
    bool? hasMaintanaceComp,
    DateTime? contractExpireDate,
  }) {
    return Building(
      id: id ?? this.id,
      buildingName: buildingName ?? this.buildingName,
      buildingType: buildingType ?? this.buildingType,
      address: address ?? this.address,
      city: city ?? this.city,
      district: district ?? this.district,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      buildingCount: buildingCount ?? this.buildingCount,
      unitsCount: unitsCount ?? this.unitsCount,
      hasElevator: hasElevator ?? this.hasElevator,
      hasMaintanaceComp: hasMaintanaceComp ?? this.hasMaintanaceComp,
      contractExpireDate: contractExpireDate ?? this.contractExpireDate,
    );
  }

  @override
  String toString() {
    return '''Building(
      id: $id,
      buildingName: $buildingName,
      buildingType: $buildingType, 
      address: $address,
      city: $city,
      district: $district,
      latitude: $latitude,
      longitude: $longitude,
      buildingCount: $buildingCount,
      unitsCount: $unitsCount,
      hasElevator: $hasElevator,
      hasMaintanaceComp: $hasMaintanaceComp,
      contractExpireDate: $contractExpireDate
    )''';
  }
}

// enum Address {
//     THE_123_MAIN_STREET_ANYTOWN_CA_90210,
//     THE_2511553
// }

// final addressValues = EnumValues({
//     "123 Main Street, Anytown, CA 90210": Address.THE_123_MAIN_STREET_ANYTOWN_CA_90210,
//     "شارع الملك المظفر 25، قسم مصر القديمه 11553، مصر": Address.THE_2511553
// });

// enum BuildingType {
//     empty
// }

// final buildingTypeValues = EnumValues({
//     "عمارة": BuildingType.empty
// });

class TaskType {
  final int id;
  final String name;

  TaskType({required this.id, required this.name});

  factory TaskType.fromJson(Map<String, dynamic> json) =>
      TaskType(id: json["id"], name: json["name"]);

  Map<String, dynamic> toJson() => {"id": id, "name": name};

  @override
  String toString() => 'TaskType(id: $id, name: $name)';
}

class TaskUser {
  final String name;
  final String? nationality;
  final String? nationalId;
  final String? email;
  final String? phone;
  final String? accountType;
  final String? module;
  final String? profilePhotoPath;

  TaskUser({
    required this.name,
    this.nationality,
    this.nationalId,
    this.email,
    this.phone,
    this.accountType,
    this.module,
    this.profilePhotoPath,
  });

  factory TaskUser.fromJson(Map<String, dynamic> json) => TaskUser(
    name: json["name"] ?? "",
    nationality: json["nationality"],
    nationalId: json["national_id"],
    email: json["email"],
    phone: json["phone"],
    accountType: json["account_type"],
    module: json["module"],
    profilePhotoPath: json["profile_photo_path"],
  );

  Map<String, dynamic> toJson() => {
    "name": name,
    "nationality": nationality,
    "national_id": nationalId,
    "email": email,
    "phone": phone,
    "account_type": accountType,
    "module": module,
    "profile_photo_path": profilePhotoPath,
  };
}

class TaskUndertaking {
  final int id;
  final int taskId;
  final String status;
  final String? pdfView;
  final String? pdfDownload;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  TaskUndertaking({
    required this.id,
    required this.taskId,
    required this.status,
    this.pdfView,
    this.pdfDownload,
    this.createdAt,
    this.updatedAt,
  });

  UndertakingModel toUndertakingModel() => UndertakingModel(
        id: id,
        taskId: taskId,
        status: status,
        pdfView: pdfView,
        pdfDownload: pdfDownload,
      );

  factory TaskUndertaking.fromJson(Map<String, dynamic> json) => TaskUndertaking(
    id: json["id"] ?? 0,
    taskId: json["task_id"] ?? 0,
    status: json["status"] ?? "",
    pdfView: json["pdf_view"],
    pdfDownload: json["pdf_download"],
    createdAt:
        json["created_at"] != null ? DateTime.parse(json["created_at"]) : null,
    updatedAt:
        json["updated_at"] != null ? DateTime.parse(json["updated_at"]) : null,
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "task_id": taskId,
    "status": status,
    "pdf_view": pdfView,
    "pdf_download": pdfDownload,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
  };

  @override
  String toString() {
    return 'TaskUndertaking(id: $id, taskId: $taskId, status: $status, createdAt: $createdAt, updatedAt: $updatedAt)';
  }
}

class ManualReport {
  final int id;
  final String? titleAr;
  final String? titleEn;
  final String title;
  final String? descriptionAr;
  final String? descriptionEn;
  final String? description;
  final String? reportPeriod;
  final String? reportPeriodText;
  final String? reportDate;
  final String? reportContentAr;
  final String? reportContentEn;
  final String? reportContent;
  final String? status;
  final String? reportType;
  final bool? isPublic;
  final String? publicToken;
  final String? publicUrl;
  final String? viewUrl;
  final String? downloadUrl;
  final String? generatedAt;
  final String? createdAt;
  final String? updatedAt;

  ManualReport({
    required this.id,
    this.titleAr,
    this.titleEn,
    required this.title,
    this.descriptionAr,
    this.descriptionEn,
    this.description,
    this.reportPeriod,
    this.reportPeriodText,
    this.reportDate,
    this.reportContentAr,
    this.reportContentEn,
    this.reportContent,
    this.status,
    this.reportType,
    this.isPublic,
    this.publicToken,
    this.publicUrl,
    this.viewUrl,
    this.downloadUrl,
    this.generatedAt,
    this.createdAt,
    this.updatedAt,
  });

  factory ManualReport.fromJson(Map<String, dynamic> json) => ManualReport(
    id: json["id"] ?? 0,
    titleAr: json["title_ar"],
    titleEn: json["title_en"],
    title: json["title"] ?? json["title_ar"] ?? json["title_en"] ?? "",
    descriptionAr: json["description_ar"],
    descriptionEn: json["description_en"],
    description: json["description"],
    reportPeriod: json["report_period"],
    reportPeriodText: json["report_period_text"],
    reportDate: json["report_date"],
    reportContentAr: json["report_content_ar"],
    reportContentEn: json["report_content_en"],
    reportContent: json["report_content"],
    status: json["status"],
    reportType: json["report_type"],
    isPublic: json["is_public"],
    publicToken: json["public_token"],
    publicUrl: json["public_url"],
    viewUrl: json["view_url"],
    downloadUrl: json["download_url"],
    generatedAt: json["generated_at"],
    createdAt: json["created_at"],
    updatedAt: json["updated_at"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "title_ar": titleAr,
    "title_en": titleEn,
    "title": title,
    "description_ar": descriptionAr,
    "description_en": descriptionEn,
    "description": description,
    "report_period": reportPeriod,
    "report_period_text": reportPeriodText,
    "report_date": reportDate,
    "report_content_ar": reportContentAr,
    "report_content_en": reportContentEn,
    "report_content": reportContent,
    "status": status,
    "report_type": reportType,
    "is_public": isPublic,
    "public_token": publicToken,
    "public_url": publicUrl,
    "view_url": viewUrl,
    "download_url": downloadUrl,
    "generated_at": generatedAt,
    "created_at": createdAt,
    "updated_at": updatedAt,
  };
}

