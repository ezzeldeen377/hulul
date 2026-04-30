import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hulul/features/orders/data/models/tracking_response.dart';
import 'package:hulul/features/orders/data/repository/orders_repository.dart';
import 'package:injectable/injectable.dart';

part 'tracking_state.dart';

@injectable
class TrackingCubit extends Cubit<TrackingState> {
  final OrdersRepository repository;

  TrackingCubit(this.repository) : super(const TrackingState());

  Future<void> getTrackingTask(
    String token,
    String langCode,
    int taskId,
  ) async {
    emit(state.copyWith(status: TrackingStatus.loading));

    final result = await repository.getTrackingTask(token, langCode, taskId);

    result.fold(
      (failure) => emit(
        state.copyWith(
          status: TrackingStatus.failure,
          errorMessage: failure.message,
        ),
      ),
      (response) => emit(
        state.copyWith(
          status: TrackingStatus.success,
          trackingResponse: response,
        ),
      ),
    );
  }
}
