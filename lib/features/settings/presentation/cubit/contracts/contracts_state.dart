import 'package:hulul/features/settings/data/models/undertaking_response.dart';

enum ContractsStatus {
  initial,
  loading,
  success,
  failure,
}
extension ContractsStateX on ContractsState {
  bool get isLoading => status == ContractsStatus.loading;
  bool get isInitial => status == ContractsStatus.initial;
  bool get isSuccess => status == ContractsStatus.success;
  bool get isFailure => status == ContractsStatus.failure;
}

class ContractsState {
  final ContractsStatus status;
  final List<UndertakingModel> contracts;
  final String message;

  const ContractsState({
    this.status = ContractsStatus.initial,
    this.contracts = const [],
    this.message = '',
  });

  ContractsState copyWith({
    ContractsStatus? status,
    List<UndertakingModel>? contracts,
    String? message,
  }) {
    return ContractsState(
      status: status ?? this.status,
      contracts: contracts ?? this.contracts,
      message: message ?? this.message,
    );
  }
}