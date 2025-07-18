// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'active_account_cubit.dart';

enum ActiveAccountStatus { initial, loading, successSendOtp,successVerify, failure }
extension ActiveAccountStatusExtension on ActiveAccountState {
  bool get isInitial => status == ActiveAccountStatus.initial;
  bool get isLoading => status == ActiveAccountStatus.loading;
  bool get isSuccessSendOtp => status == ActiveAccountStatus.successSendOtp;
  bool get isSuccessVerify => status==ActiveAccountStatus.successVerify;
  bool get isFailure => status == ActiveAccountStatus.failure;
}
class ActiveAccountState {
  final ActiveAccountStatus status;
  final String? message;
  final String idNumber;
  final bool acceptTerms;
  final bool isActive;
  
  const ActiveAccountState({
    this.status = ActiveAccountStatus.initial,
    this.message,
    this.idNumber = '',
    this.acceptTerms = false,
     this.isActive=false
  });

  ActiveAccountState copyWith({
    ActiveAccountStatus? status,
    String? message,
    String? idNumber,
    bool? acceptTerms,
    bool? isActive,
  }) {
    return ActiveAccountState(
      status: status ?? this.status,
      message: message ?? this.message,
      idNumber: idNumber ?? this.idNumber,
      acceptTerms: acceptTerms ?? this.acceptTerms,
      isActive: isActive ?? this.isActive,
    );
  }

  @override
  String toString() {
    return 'ActiveAccountState(status: $status, errorMessage: $message, idNumber: $idNumber, acceptTerms: $acceptTerms, isActive: $isActive)';
  }
}
