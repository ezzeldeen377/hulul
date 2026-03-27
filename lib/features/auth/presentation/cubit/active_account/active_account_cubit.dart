import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import 'package:hulul/features/auth/data/repositories/auth_repository.dart';
import 'package:injectable/injectable.dart';

part 'active_account_state.dart';

@injectable
class ActiveAccountCubit extends Cubit<ActiveAccountState> {
  final TextEditingController idController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  final AuthRepository repository;
  ActiveAccountCubit(this.repository) : super(const ActiveAccountState());

  void updateIdNumber(String value) {
    bool isActive = value.length >= 10;
    emit(
      state.copyWith(
        idNumber: value,
        isActive: isActive,
        status: ActiveAccountStatus.initial,
      ),
    );
  }

  void updateAcceptTerms(bool value) {
    emit(
      state.copyWith(
        acceptTerms: value,
        status: ActiveAccountStatus.initial,
      ),
    );
  }

  void activateAccount(String langCode) async {
    emit(state.copyWith(status: ActiveAccountStatus.loading));
    final response = await repository.activeAccount(
      idController.text.trim(),
      langCode,
    );
    response.fold(
      (l) => emit(
        state.copyWith(
          status: ActiveAccountStatus.failure,
          message: l.message,
        ),
      ),
      (r) {
        print(r.data.otp);
        r.success
            ? emit(
              state.copyWith(
                status: ActiveAccountStatus.successSendOtp,
                idNumber: idController.text.trim(),
                message: r.message,
              ),
            )
            : emit(
              state.copyWith(
                status: ActiveAccountStatus.failure,
                message: r.message,
              ),
            );
      },
    );
  }

  void reset() {
    emit(const ActiveAccountState());
    idController.clear();
  }

  @override
  Future<void> close() {
    idController.dispose();
    return super.close();
  }
}
