import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart';
import 'package:hulul/features/orders/data/models/tasks_response.dart';
import 'package:hulul/features/orders/data/repository/orders_repository.dart';
import 'package:hulul/features/orders/domain/usecase/get_complete_orders_usecase.dart';
import 'package:hulul/features/orders/domain/usecase/get_orders_usecase.dart';
import 'package:hulul/features/orders/domain/usecase/get_pending_orders_usecase.dart';
import 'package:hulul/features/orders/domain/usecase/get_waiting_orders_usecase.dart';
import 'package:hulul/features/orders/presentation/cubits/orders/orders_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class OrdersCubit extends Cubit<OrdersState> {
  final GetWaitingOrdersUsecase waitingOrdersUsecase;
  final GetOrdersUsecase ordersUsecase;
  final GetPendingOrdersUsecase pendingOrdersUsecase;
  final GetCompleteOrdersUsecase completeOrdersUsecase;
  final OrdersRepository repository;
  OrdersCubit(
    this.waitingOrdersUsecase,
    this.ordersUsecase,
    this.pendingOrdersUsecase,
    this.completeOrdersUsecase,
    this.repository,
  ) : super(OrdersState());

  void _safeEmit(OrdersState newState) {
    if (!isClosed) emit(newState);
  }

  Future<void> getOrders(String token, String langCode,String sort) async {
    _safeEmit(state.copyWith(status: OrdersStatus.loading));
    final response = await ordersUsecase(token, langCode,sort);
    response.fold(
      (l) => _safeEmit(
        state.copyWith(status: OrdersStatus.failure, message: l.message),
      ),
      (r) => _safeEmit(
        state.copyWith(status: OrdersStatus.success, orders: r.data),
      ),
    );
  }

  Future<void> getPendingOrders(String token, String langCode,String sort) async {
    _safeEmit(state.copyWith(status: OrdersStatus.loading));
    final response = await pendingOrdersUsecase(token, langCode,sort);
    response.fold(
      (l) => _safeEmit(
        state.copyWith(status: OrdersStatus.failure, message: l.message),
      ),
      (r) => _safeEmit(
        state.copyWith(status: OrdersStatus.success, pendingOrders: r.data),
      ),
    );
  }

  Future<void> getWaitingOrders(String token, String langCode,String sort) async {
    _safeEmit(state.copyWith(status: OrdersStatus.loading));
    final response = await waitingOrdersUsecase(token, langCode,sort);
    response.fold(
      (l) => _safeEmit(
        state.copyWith(status: OrdersStatus.failure, message: l.message),
      ),
      (r) => _safeEmit(
        state.copyWith(status: OrdersStatus.success, waitingOrders: r.data),
      ),
    );
  }

  Future<void> getCompleteOrders(String token, String langCode,String sort) async {
    _safeEmit(state.copyWith(status: OrdersStatus.loading));
    final response = await completeOrdersUsecase(token, langCode,sort);

    response.fold(
      (l) => _safeEmit(
        state.copyWith(status: OrdersStatus.failure, message: l.message),
      ),
      (r) => _safeEmit(
        state.copyWith(status: OrdersStatus.success, completeOrders: r.data),
      ),
    );
  }
void selectTask(TaskItem task){
  emit(state.copyWith(ratingTask: task));
}
  Future<void> rateService(
    String rate,
    String token,
    String taskId,
    String langCode,
  ) async {
    emit(state.copyWith(status: OrdersStatus.loading));
    final response = await repository.rateTask(token, langCode, taskId, rate);
    response.fold(
      (l) => emit(
        state.copyWith(status: OrdersStatus.failure, message: l.message),
      ),
      (r) => emit(state.copyWith(status: OrdersStatus.success,ratingTask: r.data)),
    );
  }
}
