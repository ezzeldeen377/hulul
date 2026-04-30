import 'package:hulul/features/orders/data/models/tasks_response.dart';

enum OrdersStatus {
  initial,
  loading,
  success,
  failure,
}
enum SortType{
  asc,
  dec
}

extension OrdersStateExtension on OrdersState {
  bool get isInitial => status == OrdersStatus.initial;
  bool get isLoading => status == OrdersStatus.loading;
  bool get isSuccess => status == OrdersStatus.success;
  bool get isFailure => status == OrdersStatus.failure;
}

class OrdersState {
  final OrdersStatus status;
  final List<TaskItem> orders;
  final List<TaskItem> pendingOrders;
  final List<TaskItem> waitingOrders;
  final List<TaskItem> completeOrders;
  final TaskItem? ratingTask;
  final String message;

  const OrdersState({
    this.status = OrdersStatus.initial,
    this.orders = const [],
    this.message = '',
    this.pendingOrders = const [],
    this.waitingOrders = const [],
    this.completeOrders = const [],
    this.ratingTask,
  });

  OrdersState copyWith({
    OrdersStatus? status,
    List<TaskItem>? orders,
    List<TaskItem>? pendingOrders,
    List<TaskItem>? waitingOrders,
    List<TaskItem>? completeOrders,
    TaskItem? ratingTask,
    String? message,
  }) {
    return OrdersState(
      status: status ?? this.status,
      orders: orders ?? this.orders,
      message: message ?? this.message,
      pendingOrders: pendingOrders ?? this.pendingOrders,
      waitingOrders: waitingOrders ?? this.waitingOrders,
      completeOrders: completeOrders ?? this.completeOrders,
      ratingTask: ratingTask ?? this.ratingTask,
    );
  }

  @override
  String toString() {
    return 'OrdersState(status: $status, orders: $orders, pendingOrders: $pendingOrders, waitingOrders: $waitingOrders, completeOrder: $completeOrders, ratingTask: $ratingTask, message: $message)';
  }
}