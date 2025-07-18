part of 'home_cubit.dart';

enum HomeStatus{
  initial,
  loading,
  success,
  failure,
  getMasterData
}
class HomeState {
  final HomeStatus status;
  final List<TaskItem> completeOrders;
  final String message;
  final MasterData? masterData;

  const HomeState({
    this.status = HomeStatus.initial,
    this.completeOrders = const [],
    this.message = '',
    this.masterData,
  });

  HomeState copyWith({
    HomeStatus? status,
    List<TaskItem>? completeOrders,
    String? message,
    MasterData? masterData,
  }) {
    return HomeState(
      status: status ?? this.status,
      completeOrders: completeOrders ?? this.completeOrders,
      message: message ?? this.message,
      masterData: masterData ?? this.masterData,
    );
  }
  @override
  String toString() {
    return 'HomeState(status: $status, completeOrders: $completeOrders, message: $message, masterData: $masterData)';
  }
}

extension HomeStateX on HomeState {
  bool get isInitial => status == HomeStatus.initial;
  bool get isLoading => status == HomeStatus.loading;
  bool get isSuccess => status == HomeStatus.success;
  bool get isFailure => status == HomeStatus.failure;
  bool get isGetMasterData => status == HomeStatus.getMasterData;
}
