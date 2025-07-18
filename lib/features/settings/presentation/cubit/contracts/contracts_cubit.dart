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
}
