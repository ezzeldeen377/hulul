import 'package:hulul/core/constants/app_strings.dart';

class TaskItemModel {
  final String title;
  final String time;
  final String location;
  final TaskStatus status;
  final String address;
  final bool isPriority;
  final List<String> images; // NEW

  TaskItemModel({
    required this.title,
    required this.time,
    required this.location,
    required this.status,
    required this.address,
    required this.isPriority,
    required this.images, // NEW
  });

  TaskItemModel copyWith({
    String? title,
    String? time,
    String? location,
    TaskStatus? status,
    String? address,
    bool? isPriority,
    List<String>? images, // NEW
  }) {
    return TaskItemModel(
      title: title ?? this.title,
      time: time ?? this.time,
      location: location ?? this.location,
      status: status ?? this.status,
      address: address ?? this.address,
      isPriority: isPriority ?? this.isPriority,
      images: images ?? this.images,
    );
  }

  factory TaskItemModel.fromMap(Map<String, dynamic> map) {
    return TaskItemModel(
      title: map['title'] as String,
      time: map['time'] as String,
      location: map['location'] as String,
      status: map['status'] as TaskStatus,
      address: map['address'] as String,
      isPriority: map['isPriority'] as bool,
      images: List<String>.from(map['images'] ?? []), // NEW
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'time': time,
      'location': location,
      'status': status,
      'address': address,
      'isPriority': isPriority,
      'images': images, // NEW
    };
  }

  static final List<String> _defaultImages = [
    'https://img.pikbest.com/wp/202348/polished-brick-abandoned-factory-warehouse-a-grungy-loft-with-vintage-walls-and-marble-floors-3d-interior-concept-design_9783914.jpg!bw700',
    'https://img.pikbest.com/wp/202348/polished-brick-abandoned-factory-warehouse-a-grungy-loft-with-vintage-walls-and-marble-floors-3d-interior-concept-design_9783914.jpg!bw700',
    'https://img.pikbest.com/wp/202348/polished-brick-abandoned-factory-warehouse-a-grungy-loft-with-vintage-walls-and-marble-floors-3d-interior-concept-design_9783914.jpg!bw700',
 
  ];

  static final List<TaskItemModel> tasks = [
    TaskItemModel(
      title: 'تغير سباكه',
      time: '09:00 AM - 10:00 AM',
      location: '3438 الدائري الشمالي- الرياض - السعوديه',
      status: TaskStatus.late,
      address: 'Riyadh, Riyadh, Saudi Arabia',
      isPriority: true,
      images: _defaultImages,
    ),
    TaskItemModel(
      title: 'تغير سباكه',
      time: '09:00 AM - 10:00 AM',
      location: '3438 الدائري الشمالي- الرياض - السعوديه',
      status: TaskStatus.pending,
      address: 'Riyadh, Riyadh, Saudi Arabia',
      isPriority: true,
      images: _defaultImages,
    ),
    TaskItemModel(
      title: 'تغير سباكه',
      time: '09:00 AM - 10:00 AM',
      location: '3438 الدائري الشمالي- الرياض - السعوديه',
      status: TaskStatus.late,
      address: 'Riyadh, Riyadh, Saudi Arabia',
      isPriority: false,
      images: _defaultImages,
    ),
    TaskItemModel(
      title: 'تغير سباكه',
      time: '09:00 AM - 10:00 AM',
      location: '3438 الدائري الشمالي- الرياض - السعوديه',
      status: TaskStatus.pending,
      address: 'Riyadh, Riyadh, Saudi Arabia',
      isPriority: false,
      images: _defaultImages,
    ),
    TaskItemModel(
      title: 'تغير سباكه',
      time: '09:00 AM - 10:00 AM',
      location: '3438 الدائري الشمالي- الرياض - السعوديه',
      status: TaskStatus.inProgress,
      address: 'Riyadh, Riyadh, Saudi Arabia',
      isPriority: false,
      images: _defaultImages,
    ),
    TaskItemModel(
      title: 'تغير سباكه',
      time: '09:00 AM - 10:00 AM',
      location: '3438 الدائري الشمالي- الرياض - السعوديه',
      status: TaskStatus.completed,
      address: 'Riyadh, Riyadh, Saudi Arabia',
      isPriority: false,
      images: _defaultImages,
    ),
  ];
}
