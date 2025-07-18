import 'package:bloc/bloc.dart';
import 'package:hulul/features/main/data/models/master_response.dart';
import 'package:hulul/features/main/data/repositories/main_repository.dart';
import 'package:hulul/features/orders/data/models/tasks_response.dart';
import 'package:hulul/features/orders/data/repository/orders_repository.dart';
import 'package:injectable/injectable.dart';

part 'home_state.dart';

@injectable
class HomeCubit extends Cubit<HomeState> {
  final OrdersRepository repository;
  final MainRepository mainRepository;
  HomeCubit(this.repository, this.mainRepository) : super(HomeState());

  Future<void> getCompleteOrders(String token, String langCode,String sort) async {
    _safeEmit(state.copyWith(status: HomeStatus.loading));
    final response = await repository.getCompleteOrders(token, langCode,sort);
    response.fold(
      (l) =>
          _safeEmit(state.copyWith(status: HomeStatus.failure, message: l.message)),
      (r) {
        _safeEmit(
          state.copyWith(status: HomeStatus.success, completeOrders: r.data),
        );
      },
    );
  }
  void getMasterData(String langCode) async {
    _safeEmit(state.copyWith(status: HomeStatus.loading));
    final response = await mainRepository.getMasterData(langCode);
    response.fold(
      (l) => _safeEmit(
        state.copyWith(status: HomeStatus.failure, message: l.message),
      ),
      (r) =>
          _safeEmit(state.copyWith(status: HomeStatus.getMasterData, masterData: r.data)),
    );
  }

  void _safeEmit(HomeState newState) {
    if (!isClosed) emit(newState);
  }
}
