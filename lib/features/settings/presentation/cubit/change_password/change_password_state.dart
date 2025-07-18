part of 'change_password_cubit.dart';

enum ChangePasswordStatus {
  initial,
  valid,
  invalid,
  loading,
  success,
  failure,
  passwordUpdated,
  profileUpdated
}

extension ChangePasswordStatusExtension on ChangePasswordState {
  bool get isInitial => status == ChangePasswordStatus.initial;
  bool get isLoading => status == ChangePasswordStatus.loading;
  bool get isSuccess => status == ChangePasswordStatus.success;
  bool get isFailure => status == ChangePasswordStatus.failure;
  bool get isInvalid => status == ChangePasswordStatus.invalid;
  bool get isPasswordUpdated => status == ChangePasswordStatus.passwordUpdated;
  bool get isProfileUpdated => status == ChangePasswordStatus.profileUpdated;
  bool get isValid => status == ChangePasswordStatus.valid;
}

class ChangePasswordState {
  final String currentPassword;
  final String newPassword;
  final String retypePassword;
  final bool obscureCurrentPassword;
  final bool obscureNewPassword;
  final bool obscureRetypePassword;
  final bool isPasswordEightCharacters;
  final bool hasPasswordOneCapitalLetter;
  final ChangePasswordStatus status;
  final String? message;
  final String? nationalId;
  final bool isFromActive;

  const ChangePasswordState({
    this.nationalId = "",
    this.currentPassword = '',
    this.newPassword = '',
    this.retypePassword = '',
    this.obscureCurrentPassword = true,
    this.obscureNewPassword = true,
    this.obscureRetypePassword = true,
    this.isPasswordEightCharacters = false,
    this.hasPasswordOneCapitalLetter = false,
    this.status = ChangePasswordStatus.initial,
    this.message,
    this.isFromActive = false
  });

  ChangePasswordState copyWith({
    String? nationalId,
    String? currentPassword,
    String? newPassword,
    String? retypePassword,
    bool? obscureCurrentPassword,
    bool? obscureNewPassword,
    bool? obscureRetypePassword,
    bool? isPasswordEightCharacters,
    bool? hasPasswordOneCapitalLetter,
    ChangePasswordStatus? status,
    String? message,
    bool? isFromActive
  }) {
    return ChangePasswordState(
      nationalId: nationalId ?? this.nationalId,
      currentPassword: currentPassword ?? this.currentPassword,
      newPassword: newPassword ?? this.newPassword,
      retypePassword: retypePassword ?? this.retypePassword,
      obscureCurrentPassword: obscureCurrentPassword ?? this.obscureCurrentPassword,
      obscureNewPassword: obscureNewPassword ?? this.obscureNewPassword,
      obscureRetypePassword: obscureRetypePassword ?? this.obscureRetypePassword,
      isPasswordEightCharacters: isPasswordEightCharacters ?? this.isPasswordEightCharacters,
      hasPasswordOneCapitalLetter: hasPasswordOneCapitalLetter ?? this.hasPasswordOneCapitalLetter,
      status: status ?? this.status,
      message: message ?? this.message,
      isFromActive: isFromActive ?? this.isFromActive
    );
  }

  @override
  String toString() {
    return 'ChangePasswordState(nationalId: $nationalId, currentPassword: $currentPassword, newPassword: $newPassword, retypePassword: $retypePassword, obscureCurrentPassword: $obscureCurrentPassword, obscureNewPassword: $obscureNewPassword, obscureRetypePassword: $obscureRetypePassword, isPasswordEightCharacters: $isPasswordEightCharacters, hasPasswordOneCapitalLetter: $hasPasswordOneCapitalLetter, status: $status, message: $message, isFromActive: $isFromActive)';
  }
}