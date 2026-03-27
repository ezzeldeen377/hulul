import 'package:hulul/features/auth/data/models/login_response.dart';
import 'package:hulul/features/main/data/models/master_response.dart';
import 'package:hulul/features/orders/data/models/tasks_response.dart';

class HomeResponse {
  final bool success;
  final String message;
  final HomeData data;

  HomeResponse({
    required this.success,
    required this.message,
    required this.data,
  });

  factory HomeResponse.fromJson(Map<String, dynamic> json) => HomeResponse(
    success: json["success"],
    message: json["message"],
    data: HomeData.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": message,
    "data": data.toJson(),
  };
}

class HomeData {
  final UserModel profile;
  final List<SliderModel> sliders;
  final MasterData master;
  final List<TaskItem> completedTasks;
  final TaskItem? activeTask;

  HomeData({
    required this.profile,
    required this.sliders,
    required this.master,
    required this.completedTasks,
    this.activeTask,
  });

  factory HomeData.fromJson(Map<String, dynamic> json) => HomeData(
    profile: UserModel.fromJson(json["profile"]),
    sliders: List<SliderModel>.from(
      json["sliders"].map((x) => SliderModel.fromJson(x)),
    ),
    master: MasterData.fromJson(json["master"]),
    completedTasks: List<TaskItem>.from(
      json["completed_tasks"].map((x) => TaskItem.fromJson(x)),
    ),
    activeTask:
        json["active_task"] == null
            ? null
            : TaskItem.fromJson(json["active_task"]),
  );

  Map<String, dynamic> toJson() => {
    "profile": profile.toJson(),
    "sliders": List<dynamic>.from(sliders.map((x) => x.toJson())),
    "master": master.toJson(),
    "completed_tasks": List<dynamic>.from(
      completedTasks.map((x) => x.toJson()),
    ),
    "active_task": activeTask?.toJson(),
  };
}

class SliderModel {
  final int id;
  final String title;
  final String subTitle;
  final String description;
  final String imageUrl;

  SliderModel({
    required this.id,
    required this.title,
    required this.subTitle,
    required this.description,
    required this.imageUrl,
  });

  factory SliderModel.fromJson(Map<String, dynamic> json) => SliderModel(
    id: json["id"],
    title: json["title"] ?? "",
    subTitle: json["sub_title"] ?? "",
    description: json["description"] ?? "",
    imageUrl: json["image_url"] ?? "",
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "title": title,
    "sub_title": subTitle,
    "description": description,
    "image_url": imageUrl,
  };
}
