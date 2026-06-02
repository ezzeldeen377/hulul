import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:hulul/core/common/models/work_interval.dart';
import 'package:hulul/core/helper/date_helper.dart';
import 'package:hulul/core/utils/image_pick_helper.dart';
import 'package:hulul/features/main/data/models/services_response.dart';
import 'package:hulul/features/main/data/models/request_order_model.dart';
import 'package:hulul/features/main/presentation/bloc/request_service/request_service_state.dart';
import 'package:hulul/features/orders/data/models/tasks_response.dart';
import 'package:hulul/features/orders/data/repository/orders_repository.dart';
import 'package:image_picker/image_picker.dart';
import 'package:injectable/injectable.dart';
import 'package:intl/intl.dart';

@injectable
class RequestServiceCubit extends Cubit<RequestServiceState> {
  RequestServiceCubit(this.ordersRepository)
    : super(const RequestServiceState());
  final OrdersRepository ordersRepository;
  final TextEditingController titleController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController startDateController = TextEditingController(
    text: DateFormat('dd/MM/yyyy').format(DateTime.now()),
  );
  final TextEditingController locationController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController typeController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Future<void> close() {
    titleController.dispose();
    descriptionController.dispose();
    startDateController.dispose();
    locationController.dispose();
    phoneController.dispose();
    typeController.dispose();
    return super.close();
  }

  void initializeDefaultBuilding(List<Building> buildings) {
    if (state.selectedBuilding == null && buildings.isNotEmpty) {
      emit(state.copyWith(selectedBuilding: buildings.first));
    }
  }

  void updateServiceSelected(ServiceModel? service) {
    emit(state.copyWith(selectedService: service, selectedSubService: null));
  }

  void updateSubServiceSelected(ServiceModel? subService) {
    emit(state.copyWith(selectedSubService: subService));
  }

  void updateLocation(LatLng location) {
    locationController.text = "تم تحديد موقعك";
    emit(state.copyWith(selectedLocation: location));
  }

  void selectTime(WorkInterval time) {
    emit(state.copyWith(selectedTime: time));
  }

  void selectDate(DateTime date) {
    startDateController.text = DateFormat('dd/MM/yyyy').format(date);
    emit(state.copyWith(selectedDate: date));
  }

  bool _isPicking = false;

  Future<void> pickAndAddImages({required ImageSource source}) async {
    if (_isPicking) return;
    _isPicking = true;

    List<XFile> newImages = [];
    if (source == ImageSource.camera) {
      final image = await ImagePickHelper.pickImageFromCamera();
      if (image != null) newImages.add(image);
    } else {
      newImages = await ImagePickHelper.pickMultipleImages() ?? [];
    }

    final updatedImages = <XFile>[
      ...(state.selectedImages ?? []),
      ...newImages,
    ];
    emit(state.copyWith(selectedImages: updatedImages));
    _isPicking = false;
  }

  void removeImage(XFile image) {
    final updatedImages = List<XFile>.from(state.selectedImages ?? [])
      ..remove(image);
    emit(state.copyWith(selectedImages: updatedImages));
  }

  void clearImages() {
    emit(state.copyWith(selectedImages: []));
  }

  void changeSelectedBuilding(Building? building) {
    emit(state.copyWith(selectedBuilding: building));
  }

  void initialServices(List<ServiceModel> services) {
    ServiceModel? currentService = state.selectedService;
    ServiceModel? currentSubService = state.selectedSubService;

    if (currentService != null && currentService.parentId != null) {
      final parent = services.firstWhere(
        (element) => element.id == currentService!.parentId,
        orElse: () => currentService!,
      );
      if (parent != currentService) {
        currentSubService = currentService;
        currentService = parent;
      }
    }

    emit(
      state.copyWith(
        services: services,
        selectedService: currentService,
        selectedSubService: currentSubService,
      ),
    );
  }

  void changeSelectedLocation(LatLng? location) {
    final newBuilding = state.selectedBuilding?.copyWith(
      latitude: location?.latitude,
      longitude: location?.longitude,
    );
    emit(
      state.copyWith(selectedLocation: location, selectedBuilding: newBuilding),
    );
  }

  void createRequestService(String token, String langCode, int userId) async {
    if (!formKey.currentState!.validate()) return;
    emit(state.copyWith(status: RequestServiceStatus.loading));
    final result = await ordersRepository.createOrder(
      token,
      langCode,
      getRequestOrderModel(userId),
    );
    result.fold((l) {
      emit(
        state.copyWith(
          status: RequestServiceStatus.error,
          errorMessage: l.message,
        ),
      );
    }, (r) => emit(state.copyWith(status: RequestServiceStatus.success)));
  }

  RequestOrderModel getRequestOrderModel(int userId) {
    return RequestOrderModel(
      clientId: userId,
      details: descriptionController.text,
      typeId: state.selectedSubService?.id ?? state.selectedService?.id ?? 8,
      buildingId: state.selectedBuilding!.id,
      taskBuildingAddress: state.selectedBuilding?.address ?? "",
      startDate: state.selectedDate ?? DateTime.now(),
      startTime: DateFormat('hh:mm a', 'en').format(state.selectedTime!.start),
      endTime: DateFormat('hh:mm a', 'en').format(state.selectedTime!.end),
      taskBuildingLongitude: state.selectedBuilding!.latitude,
      taskBuildingLatitude: state.selectedBuilding!.longitude,
      attachment: state.selectedImages ?? [],
    );
  }

  void generateTimeIntervals(String start, String end) {
    final intervals = DateHelper.generateTimeIntervals(start, end);
    emit(state.copyWith(workIntervals: intervals));
  }
}
