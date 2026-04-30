class TrackingResponse {
  final bool success;
  final String message;
  final TrackingData data;

  TrackingResponse({
    required this.success,
    required this.message,
    required this.data,
  });

  factory TrackingResponse.fromJson(Map<String, dynamic> json) =>
      TrackingResponse(
        success: json["success"] ?? false,
        message: json["message"] ?? "",
        data: TrackingData.fromJson(json["data"] ?? {}),
      );
}

class TrackingData {
  final int taskId;
  final String taskNumber;
  final String status;
  final Technician? technician;
  final int? estimatedArrivalMinutes;
  final List<TimelineStep> timeline;

  TrackingData({
    required this.taskId,
    required this.taskNumber,
    required this.status,
    this.technician,
    this.estimatedArrivalMinutes,
    required this.timeline,
  });

  factory TrackingData.fromJson(Map<String, dynamic> json) => TrackingData(
    taskId: json["task_id"] ?? 0,
    taskNumber: json["task_number"]?.toString() ?? "",
    status: json["status"] ?? "",
    technician:
        json["technician"] == null
            ? null
            : Technician.fromJson(json["technician"]),
    estimatedArrivalMinutes: json["estimated_arrival_minutes"],
    timeline: List<TimelineStep>.from(
      (json["timeline"] ?? []).map((x) => TimelineStep.fromJson(x)),
    ),
  );
}

class Technician {
  final int technicianId;
  final String technicianName;
  final String technicianPhone;
  final String technicianProfilePictureUrl;
  final String callUrl;
  final String whatsappUrl;

  Technician({
    required this.technicianId,
    required this.technicianName,
    required this.technicianPhone,
    required this.technicianProfilePictureUrl,
    required this.callUrl,
    required this.whatsappUrl,
  });

  factory Technician.fromJson(Map<String, dynamic> json) => Technician(
    technicianId: json["technician_id"] ?? 0,
    technicianName: json["technician_name"] ?? "",
    technicianPhone: json["technician_phone"] ?? "",
    technicianProfilePictureUrl: json["technician_profile_picture_url"] ?? "",
    callUrl: json["call_url"] ?? "",
    whatsappUrl: json["whatsapp_url"] ?? "",
  );
}

class TimelineStep {
  final String statusKey;
  final String labelAr;
  final String labelEn;
  final String? timestamp;
  final bool completed;

  TimelineStep({
    required this.statusKey,
    required this.labelAr,
    required this.labelEn,
    this.timestamp,
    required this.completed,
  });

  factory TimelineStep.fromJson(Map<String, dynamic> json) => TimelineStep(
    statusKey: json["status_key"] ?? "",
    labelAr: json["label_ar"] ?? "",
    labelEn: json["label_en"] ?? "",
    timestamp: json["timestamp"],
    completed: json["completed"] ?? false,
  );
}
