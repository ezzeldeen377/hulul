import 'package:hulul/features/auth/data/models/login_response.dart';
import 'package:image_picker/image_picker.dart';

enum EditProfileStatus {
  initial,
  error,
  loading,
  success,
  loggedIn
}

class EditProfileState {
  final EditProfileStatus status;
  final String message;
  final UserModel? user;
  final bool isFromActive;
  final String token;
  final XFile? selectedImage;

  const EditProfileState({
    this.status = EditProfileStatus.initial,
    this.message = '',
    this.user,
    this.isFromActive = false,
    this.token = "",
    this.selectedImage,
  });

  EditProfileState copyWith({
    EditProfileStatus? status,
    String? message,
    UserModel? user,
    bool? isFromActive,
    String? token,
    XFile? selectedImage,
  }) {
    return EditProfileState(
      status: status ?? this.status,
      message: message ?? this.message,
      user: user ?? this.user,
      isFromActive: isFromActive ?? this.isFromActive,
      token: token ?? this.token,
      selectedImage: selectedImage ?? this.selectedImage,
    );
  }

  @override
  String toString() {
    return 'EditProfileState(status: $status, message: $message, user: $user, isFromActive: $isFromActive, token: $token, selectedImage: $selectedImage)';
  }
}

extension EditProfileStateX on EditProfileState {
  bool get isInitial => status == EditProfileStatus.initial;
  bool get isLoading => status == EditProfileStatus.loading;
  bool get isSuccess => status == EditProfileStatus.success;
  bool get isError => status == EditProfileStatus.error;
  bool get isLoggedIn => status == EditProfileStatus.loggedIn;
}