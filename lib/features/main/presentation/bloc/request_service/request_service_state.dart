import 'package:hulul/core/common/models/work_interval.dart';
import 'package:hulul/features/main/data/models/services_response.dart';
import 'package:hulul/features/orders/data/models/tasks_response.dart';
import 'package:image_picker/image_picker.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

enum RequestServiceStatus { initial, loading, success, error }

class RequestServiceState {
  final RequestServiceStatus status;
  final ServiceModel? selectedService;
  final ServiceModel? selectedSubService;
  final List<ServiceModel> services;
  final String? errorMessage;
  final List<XFile>? selectedImages;
  final WorkInterval? selectedTime;
  final LatLng? selectedLocation;
  final DateTime? selectedDate;
  final Building? selectedBuilding;
  final List<WorkInterval> workIntervals;

  const RequestServiceState({
    this.status = RequestServiceStatus.initial,
    this.selectedService,
    this.selectedSubService,
    this.services = const [],
    this.errorMessage,
    this.selectedImages,
    this.selectedTime,
    this.selectedLocation,
    this.selectedDate,
    this.selectedBuilding,
    this.workIntervals = const [],
  });

  get selectedIntervals => null;

  RequestServiceState copyWith({
    RequestServiceStatus? status,
    ServiceModel? selectedService,
    ServiceModel? selectedSubService,
    List<ServiceModel>? services,
    String? errorMessage,
    List<XFile>? selectedImages,
    WorkInterval? selectedTime,
    LatLng? selectedLocation,
    DateTime? selectedDate,
    Building? selectedBuilding,
    List<WorkInterval>? workIntervals,
  }) {
    return RequestServiceState(
      status: status ?? this.status,
      selectedService: selectedService ?? this.selectedService,
      selectedSubService: selectedSubService ?? this.selectedSubService,
      services: services ?? this.services,
      errorMessage: errorMessage ?? this.errorMessage,
      selectedImages: selectedImages ?? this.selectedImages,
      selectedTime: selectedTime ?? this.selectedTime,
      selectedLocation: selectedLocation ?? this.selectedLocation,
      selectedDate: selectedDate ?? this.selectedDate,
      selectedBuilding: selectedBuilding ?? this.selectedBuilding,
      workIntervals: workIntervals ?? this.workIntervals,
    );
  }

  @override
  String toString() {
    return 'RequestServiceState(status: $status,  errorMessage: $errorMessage, )';
  }
}

extension RequestServiceStateX on RequestServiceState {
  bool get isInitial => status == RequestServiceStatus.initial;
  bool get isLoading => status == RequestServiceStatus.loading;
  bool get isSuccess => status == RequestServiceStatus.success;
  bool get isError => status == RequestServiceStatus.error;

  bool isSelected(WorkInterval time) => selectedTime == time;
  bool isSelectedBuilding(Building building) => selectedBuilding?.id == building.id;
  bool isSelectedInterval(WorkInterval interval) => 
      workIntervals.any((element) => element == interval);
}
