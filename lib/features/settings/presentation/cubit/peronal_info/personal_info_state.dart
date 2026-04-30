import 'package:hulul/features/auth/data/models/login_response.dart';
import 'package:hulul/features/orders/data/models/tasks_response.dart';
import 'package:image_picker/image_picker.dart';

enum PersonalInfoStatus {
  initial,
  loading,
  success,
  error,
}
extension PersonalInfoStateX on PersonalInfoState {
  bool get isLoading => status == PersonalInfoStatus.loading;
  bool get isSuccess => status == PersonalInfoStatus.success;
  bool get isError => status == PersonalInfoStatus.error;
  bool get isInitial => status == PersonalInfoStatus.initial;
}

class PersonalInfoState {
  final PersonalInfoStatus status;
  final XFile? selectedImage;
  final Building? selectedBuilding;
  final UserModel? user;
  final String? message;
  
  const PersonalInfoState({
    this.status = PersonalInfoStatus.initial,
    this.selectedImage,
    this.selectedBuilding,
    this.user,
    this.message,
  });

  PersonalInfoState copyWith({
    PersonalInfoStatus? status,
    XFile? selectedImage,
    Building? selectedBuilding,
    UserModel? user,
    String? message,
  }) {
    return PersonalInfoState(
      status: status ?? this.status,
      selectedImage: selectedImage ?? this.selectedImage,
      selectedBuilding: selectedBuilding ?? this.selectedBuilding,
      user: user ?? this.user,
      message: message ?? this.message,
    );
  }
}
