import 'package:hulul/features/main/data/models/master_response.dart';

enum MainStatus {
  initial,
  loading,
  success,
  error,
}
extension MainStateX on MainState {
  bool get isLoading => status == MainStatus.loading;
  bool get isSuccess => status == MainStatus.success;
  bool get isInitial => status == MainStatus.initial; 
  bool get isError => status == MainStatus.error; 
}
class MainState {
  final MainStatus status;
  final MasterData? masterData;
  final String? errorMessage;

  const MainState({
    this.status = MainStatus.initial,
    this.masterData,
    this.errorMessage,
  });

  MainState copyWith({
    MainStatus? status,
    MasterData? masterData,
    String? errorMessage,
  }) {
    return MainState(
      status: status ?? this.status,
      masterData: masterData ?? this.masterData,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  String toString() {
    return 'MainState(status: $status, masterData: $masterData, errorMessage: $errorMessage)';
  }
}