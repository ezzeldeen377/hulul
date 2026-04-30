enum VerifyStatus { initial, error, loading, success, loginSuccess }

extension VerifyStateX on VerifyState {
  bool get isInitial => status == VerifyStatus.initial;
  bool get isError => status == VerifyStatus.error;
  bool get isLoading => status == VerifyStatus.loading;
  bool get isSuccess => status == VerifyStatus.success;
  bool get isLoginSuccess => status == VerifyStatus.loginSuccess;
}

class VerifyState {
  final VerifyStatus status;
  final String message;
  final String nationalId;
  final bool isFromActive;
  // Login OTP flow fields
  final bool isFromLogin;
  final String? password;
  final bool? rememberMe;
  final String? token;

  const VerifyState({
    this.status = VerifyStatus.initial,
    this.message = '',
    this.nationalId = '',
    this.isFromActive = false,
    this.isFromLogin = false,
    this.password,
    this.rememberMe,
    this.token,
  });

  VerifyState copyWith({
    VerifyStatus? status,
    String? message,
    String? nationalId,
    bool? isFromActive,
    bool? isFromLogin,
    String? password,
    bool? rememberMe,
    String? token,
  }) {
    return VerifyState(
      status: status ?? this.status,
      message: message ?? this.message,
      nationalId: nationalId ?? this.nationalId,
      isFromActive: isFromActive ?? this.isFromActive,
      isFromLogin: isFromLogin ?? this.isFromLogin,
      password: password ?? this.password,
      rememberMe: rememberMe ?? this.rememberMe,
      token: token ?? this.token,
    );
  }
}