import 'package:image_picker/image_picker.dart';

class RequestOrderModel {
  final String details;
  final int clientId;
  final int typeId;
  final DateTime startDate;
  final String startTime;
  final String endTime;
  
  final int buildingId;
  final String taskBuildingAddress;
  final double taskBuildingLatitude;
  final double taskBuildingLongitude;
  final List<XFile> attachment;

  const RequestOrderModel({
    required this.details,
    required this.clientId,
    required this.typeId,
    required this.startDate,
    required this.startTime,
    required this.endTime,
    required this.buildingId,
    required this.taskBuildingAddress,
    required this.taskBuildingLatitude,
    required this.taskBuildingLongitude,
    required this.attachment,
  });

  RequestOrderModel copyWith({
    String? details,
    int? clientId,
    int? typeId,
    DateTime? startDate,
    String? startTime,
    String? endTime,
    int? buildingId,
    String? taskBuildingAddress,
    double? taskBuildingLatitude,
    double? taskBuildingLongitude,
    List<XFile>? attachment,
  }) {
    return RequestOrderModel(
      details: details ?? this.details,
      clientId: clientId ?? this.clientId,
      typeId: typeId ?? this.typeId,
      startDate: startDate ?? this.startDate,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      buildingId: buildingId ?? this.buildingId,
      taskBuildingAddress: taskBuildingAddress ?? this.taskBuildingAddress,
      taskBuildingLatitude: taskBuildingLatitude ?? this.taskBuildingLatitude,
      taskBuildingLongitude: taskBuildingLongitude ?? this.taskBuildingLongitude,
      attachment: attachment ?? this.attachment,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'details': details,
      'client_id': clientId,
      'type_id': typeId,
      'start_date': startDate.toIso8601String(),
      'start_time': startTime,
      'end_time': endTime,
      'building_id': buildingId,
      'task_building_address': taskBuildingAddress,
      'task_building_latitude': taskBuildingLatitude,
      'task_building_longitude': taskBuildingLongitude,
      'attachment': attachment.map((file) => file.path).toList(),
    };
  }

  factory RequestOrderModel.fromJson(Map<String, dynamic> json) {
    return RequestOrderModel(
      details: json['details'] as String,
      clientId: json['client_id'] as int,
      typeId: json['type_id'] as int,
      startDate: DateTime.parse(json['start_date'] as String),
      startTime: json['start_time'] as String,
      endTime: json['end_time'] as String,
      buildingId: json['building_id'] as int,
      taskBuildingAddress: json['task_building_address'] as String,
      taskBuildingLatitude: json['task_building_latitude'] as double,
      taskBuildingLongitude: json['task_building_longitude'] as double,
      attachment: (json['attachment'] as List).map((path) => XFile(path as String)).toList(),
    );
  }

  @override
  String toString() {
    return 'RequestOrderModel(details: $details, clientId: $clientId, typeId: $typeId, startDate: $startDate, startTime: $startTime, endTime: $endTime, buildingId: $buildingId, taskBuildingAddress: $taskBuildingAddress, taskBuildingLatitude: $taskBuildingLatitude, taskBuildingLongitude: $taskBuildingLongitude, attachment: $attachment)';
  }
}