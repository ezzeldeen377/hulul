import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hulul/features/settings/data/repository/settings_repository.dart';
import 'package:hulul/features/settings/presentation/cubit/contracts/contracts_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class ContractsCubit extends Cubit<ContractsState> {
  final SettingsRepository repository;
  ContractsCubit(this.repository) : super(ContractsState());

  void getUnderTakings(String token, String langCode) async {
    emit(state.copyWith(status: ContractsStatus.loading));
    final result = await repository.getUnderTakings(token, langCode);
    result.fold(
      (failure) {
        emit(
          state.copyWith(
            status: ContractsStatus.failure,
            message: failure.message,
          ),
        );
      },
      (undertakings) {
        emit(
          state.copyWith(
            status: ContractsStatus.success,
            contracts: undertakings.data,
          ),
        );
      },
    );
  }

  Future<void> acceptUndertaking(
    String token,
    String langCode,
    int undertakingId,
    int? taskId,
    List<int>? attachmentBytes,
  ) async {
    emit(state.copyWith(status: ContractsStatus.loading));
    if (attachmentBytes != null && taskId != null) {
      final attachResult = await repository.attachUndertakingSignature(
        token,
        langCode,
        taskId,
        undertakingId,
        attachmentBytes,
      );
      if (attachResult.isLeft()) {
        final failure = attachResult.fold((l) => l, (r) => throw Exception());
        emit(
          state.copyWith(
            status: ContractsStatus.failure,
            message: failure.message,
          ),
        );
        return;
      }
    }
    final result = await repository.acceptUndertaking(
      token,
      langCode,
      undertakingId,
    );
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: ContractsStatus.failure,
          message: failure.message,
        ),
      ),
      (success) {
        getUnderTakings(token, langCode); // refresh list
      },
    );
  }

  Future<void> rejectUndertaking(
    String token,
    String langCode,
    int undertakingId,
    String rejectionReason,
  ) async {
    emit(state.copyWith(status: ContractsStatus.loading));
    final result = await repository.rejectUndertaking(
      token,
      langCode,
      undertakingId,
      rejectionReason,
    );
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: ContractsStatus.failure,
          message: failure.message,
        ),
      ),
      (success) {
        getUnderTakings(token, langCode); // refresh list
      },
    );
  }
}
