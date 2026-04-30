part of 'home_cubit.dart';

enum HomeStatus { initial, loading, success, failure }

class HomeState {
  final HomeStatus status;
  final List<TaskItem> completeOrders;
  final List<SliderModel> sliders;
  final UserModel? userProfile;
  final TaskItem? activeTask;
  final String message;
  final List<ServiceModel> services;

  const HomeState({
    this.status = HomeStatus.initial,
    this.completeOrders = const [],
    this.sliders = const [],
    this.userProfile,
    this.activeTask,
    this.message = '',
    this.services = const [],
  });

  HomeState copyWith({
    HomeStatus? status,
    List<TaskItem>? completeOrders,
    List<SliderModel>? sliders,
    UserModel? userProfile,
    TaskItem? activeTask,
    String? message,
    List<ServiceModel>? services,
  }) {
    return HomeState(
      status: status ?? this.status,
      completeOrders: completeOrders ?? this.completeOrders,
      sliders: sliders ?? this.sliders,
      userProfile: userProfile ?? this.userProfile,
      activeTask: activeTask ?? this.activeTask,
      message: message ?? this.message,
      services: services ?? this.services,
    );
  }

  @override
  String toString() {
    return 'HomeState(status: $status, completeOrders: $completeOrders, sliders: $sliders, userProfile: $userProfile, activeTask: $activeTask, message: $message, services: $services)';
  }
}

extension HomeStateX on HomeState {
  bool get isInitial => status == HomeStatus.initial;
  bool get isLoading => status == HomeStatus.loading;
  bool get isSuccess => status == HomeStatus.success;
  bool get isFailure => status == HomeStatus.failure;
}
