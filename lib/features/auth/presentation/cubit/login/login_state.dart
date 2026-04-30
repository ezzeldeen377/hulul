import 'package:hulul/features/auth/data/models/login_response.dart';

enum LoginStatus { initial, error, loading, success, requiresOtp }
extension LoginStateX on LoginState {
  bool get isInitial => status == LoginStatus.initial;
  bool get isError => status == LoginStatus.error;
  bool get isLoading => status == LoginStatus.loading;
  bool get isSuccess => status == LoginStatus.success;
  bool get isRequiresOtp => status == LoginStatus.requiresOtp;

  bool get hasError => message != null;
  bool get hasUser => user != null;
}
class LoginState {
  final LoginStatus status;
  final String? message;
  final bool isActive;
  final bool? rememberMe;
  final UserModel? user;
  final String? token;
  final bool? obscurePassword;
  final String? nationalId;

  const LoginState({
    this.status = LoginStatus.initial,
    this.message,
    this.isActive = false,
    this.rememberMe = false,
    this.user,
    this.token,
    this.obscurePassword = true,
    this.nationalId,
  });

  LoginState copyWith({
    LoginStatus? status,
    String? message,
    bool? isActive,
    bool? rememberMe,
    UserModel? user,
    String? token,
    bool? obscurePassword,
    String? nationalId,
  }) {
    return LoginState(
      status: status ?? this.status,
      message: message ?? this.message,
      isActive: isActive ?? this.isActive,
      rememberMe: rememberMe ?? this.rememberMe,
      user: user ?? this.user,
      token: token ?? this.token,
      obscurePassword: obscurePassword ?? this.obscurePassword,
      nationalId: nationalId ?? this.nationalId,
    );
  }

  @override
  String toString() {
    return 'LoginState(status: $status, message: $message, isActive: $isActive, rememberMe: $rememberMe, user: $user)';
  }
}
