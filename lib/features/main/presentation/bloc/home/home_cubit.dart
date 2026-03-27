import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hulul/features/auth/data/models/login_response.dart';
import 'package:hulul/features/main/data/models/home_response.dart';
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
  HomeCubit(this.repository, this.mainRepository) : super(const HomeState());

  Future<void> getCompleteOrders(
    String token,
    String langCode,
    String sort,
  ) async {
    _safeEmit(state.copyWith(status: HomeStatus.loading));
    final response = await repository.getCompleteOrders(token, langCode, sort);
    response.fold(
      (l) => _safeEmit(
        state.copyWith(status: HomeStatus.failure, message: l.message),
      ),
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
      (r) => _safeEmit(
        state.copyWith(status: HomeStatus.getMasterData, masterData: r.data),
      ),
    );
  }

  Future<void> getHomeData(String token, String langCode) async {
    _safeEmit(state.copyWith(status: HomeStatus.loading));
    final response = await mainRepository.getHomeData(token, langCode);
    response.fold(
      (l) => _safeEmit(
        state.copyWith(status: HomeStatus.failure, message: l.message),
      ),
      (r) {
        _safeEmit(
          state.copyWith(
            status: HomeStatus.success,
            masterData: r.data.master,
            sliders: r.data.sliders,
            userProfile: r.data.profile,
            activeTask: r.data.activeTask,
            completeOrders: r.data.completedTasks,
          ),
        );
      },
    );
  }

  void _safeEmit(HomeState newState) {
    if (!isClosed) emit(newState);
  }
}
