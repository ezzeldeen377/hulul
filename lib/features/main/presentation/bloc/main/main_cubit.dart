import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hulul/features/main/data/repositories/main_repository.dart';
import 'package:hulul/features/main/presentation/bloc/main/main_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class MainCubit extends Cubit<MainState> {
  MainCubit(this._repository) : super(MainState());
  final MainRepository _repository;

  void getMasterData(String langCode) async {
    emit(state.copyWith(status: MainStatus.loading));
    final response = await _repository.getMasterData(langCode);
    response.fold(
      (l) => emit(
        state.copyWith(status: MainStatus.error, errorMessage: l.message),
      ),
      (r) =>
          emit(state.copyWith(status: MainStatus.success, masterData: r.data)),
    );
  }
}
