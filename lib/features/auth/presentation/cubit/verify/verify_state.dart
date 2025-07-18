enum VerifyStatus{
  initial,
  error,
  loading,
  success
}
extension VerifyStateX on VerifyState{
  bool get isInitial => status == VerifyStatus.initial;
  bool get isError => status == VerifyStatus.error;
  bool get isLoading => status == VerifyStatus.loading;
  bool get isSuccess => status == VerifyStatus.success;

}
class VerifyState {
  final VerifyStatus status;
  final String message;
  final String nationalId;
  final bool isFromActive;

  const VerifyState({
    this.status = VerifyStatus.initial,
    this.message = '',
    this.nationalId = '',
    this.isFromActive=false
  });

  VerifyState copyWith({
    VerifyStatus? status,
    String? message,
    String? nationalId,
    bool? isFromActive
  }) {
    return VerifyState(
      status: status ?? this.status,
      message: message ?? this.message,
      nationalId: nationalId ?? this.nationalId,
      isFromActive: isFromActive??this.isFromActive
    );
  }
}