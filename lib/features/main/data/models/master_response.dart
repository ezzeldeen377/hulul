// To parse this JSON data, do
//
//     final masterResponse = masterResponseFromJson(jsonString);

import 'dart:convert';
import 'dart:ui';

import 'package:hulul/core/constants/app_icons.dart';
import 'package:hulul/core/constants/app_strings.dart';
import 'package:hulul/core/theme/app_colors.dart';

MasterResponse masterResponseFromJson(String str) =>
    MasterResponse.fromJson(json.decode(str));

String masterResponseToJson(MasterResponse data) => json.encode(data.toJson());

class MasterResponse {
  final bool success;
  final String message;
  final MasterData data;

  MasterResponse({
    required this.success,
    required this.message,
    required this.data,
  });

  MasterResponse copyWith({bool? success, String? message, MasterData? data}) =>
      MasterResponse(
        success: success ?? this.success,
        message: message ?? this.message,
        data: data ?? this.data,
      );

  factory MasterResponse.fromJson(Map<String, dynamic> json) => MasterResponse(
    success: json["success"],
    message: json["message"],
    data: MasterData.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": message,
    "data": data.toJson(),
  };
}

class MasterData {
  final List<Service> cleanServices;
  final List<Service> maintainServices;
  final List<Service> otherServices;
  final List<TaskStatus> taskStatuses;
  final String workStartTime;
  final String workEndTime;

  MasterData({
    required this.cleanServices,
    required this.maintainServices,
    required this.otherServices,
    required this.taskStatuses,
    required this.workStartTime,
    required this.workEndTime,
  });

  MasterData copyWith({
    List<Service>? cleanServices,
    List<Service>? maintainServices,
    List<Service>? otherServices,
    List<TaskStatus>? taskStatuses,
    String? workStartTime,
    String? workEndTime,
  }) => MasterData(
    cleanServices: cleanServices ?? this.cleanServices,
    maintainServices: maintainServices ?? this.maintainServices,
    otherServices: otherServices ?? this.otherServices,
    taskStatuses: taskStatuses ?? this.taskStatuses,
    workStartTime: workStartTime ?? this.workStartTime,
    workEndTime: workEndTime ?? this.workEndTime,
  );

  factory MasterData.fromJson(Map<String, dynamic> json) => MasterData(
    cleanServices: List<Service>.from(
      json["clean_services"].map((x) => Service.fromJson(x)),
    ),
    maintainServices: List<Service>.from(
      json["maintain_services"].map((x) => Service.fromJson(x)),
    ),
    otherServices: List<Service>.from(
      json["other_services"]?.map((x) => Service.fromJson(x)) ?? [],
    ),
    taskStatuses: List<TaskStatus>.from(
      json["task_statuses"].map((x) => TaskStatusExtension.fromString(x)),
    ),
    workStartTime: json["work_start_time"] ?? "08:00",
    workEndTime: json["work_end_time"] ?? "18:00",
  );

  Map<String, dynamic> toJson() => {
    "clean_services": List<dynamic>.from(cleanServices.map((x) => x.toJson())),
    "maintain_services": List<dynamic>.from(
      maintainServices.map((x) => x.toJson()),
    ),
    "other_services": List<dynamic>.from(otherServices.map((x) => x.toJson())),
    "task_statuses": List<String>.from(taskStatuses.map((x) => x.title)),
    "work_start_time": workStartTime,
    "work_end_time": workEndTime,
  };

  @override
  String toString() {
    return 'MasterData(cleanServices: $cleanServices, maintainServices: $maintainServices, otherServices: $otherServices, taskStatuses: $taskStatuses, workStartTime: $workStartTime, workEndTime: $workEndTime)';
  }
}

class Service {
  final int id;
  final String name;

  Service({required this.id, required this.name});

  Service copyWith({int? id, String? name}) =>
      Service(id: id ?? this.id, name: name ?? this.name);

  factory Service.fromJson(Map<String, dynamic> json) =>
      Service(id: json["id"], name: json["name"]);

  Map<String, dynamic> toJson() => {"id": id, "name": name};

  @override
  String toString() {
    return 'Service(id: $id, name: $name)';
  }
}

extension ServiceExtension on Service {
  Color get color {
    switch (id) {
      case 1: // Cleaning
        return AppColors.orangelight; // Green
      case 2: // Maintenance
        return AppColors.purpleLight; // Blue
      case 3: // Painting
        return AppColors.pinkLight; // Amber
      case 4: // Plumbing
        return AppColors.orangelight; // Green
      case 5: // Maintenance
        return AppColors.purpleLight; // Blue
      case 6: // Painting
        return AppColors.pinkLight; // A/ Brown
      case 7: // HVAC
        return AppColors.orangelight; // Green
      case 8: // Maintenance
        return AppColors.purpleLight; // Blue
      case 9: // Painting
        return AppColors.pinkLight; // A/ Blue Grey
      case 10: // HVAC
        return AppColors.orangelight; // Green
      case 11: // Maintenance
        return AppColors.purpleLight; // Blue
      case 12: // Painting
        return AppColors.pinkLight; // AGrey
      case 13: // HVAC
        return AppColors.orangelight; // Green
      default:
        return const Color(0xFF9E9E9E); // Grey
    }
  }

  String get icon {
    switch (id) {
      case 1: // Cleaning
        return AppIcons.ac;
      case 2: // Maintenance
        return AppIcons.plumbing;
      case 3: // Painting
        return AppIcons.electricsty;
      case 4: // Plumbing
        return AppIcons.waterPumb;
      case 5: // Electrical
        return AppIcons.insects;
      case 6: // Carpentry
        return AppIcons.paint;
      case 7: // HVAC
        return AppIcons.clean;
      case 8: // HVAC
        return AppIcons.cleanWaterStock;
      case 9: // HVAC
        return AppIcons.cleanFront;
      case 10: // HVAC
        return AppIcons.cleanFloor;
      case 11: // HVAC
        return AppIcons.cleanAc;
      case 12: // HVAC
        return AppIcons.fillFaroun;
      case 13: // HVAC
        return AppIcons.more;
      default:
        return AppIcons.more;
    }
  }
}
