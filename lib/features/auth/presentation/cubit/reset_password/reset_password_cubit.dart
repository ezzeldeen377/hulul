import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import 'package:hulul/features/auth/data/repositories/auth_repository.dart';
import 'package:injectable/injectable.dart';

part 'reset_password_state.dart';

@injectable
class ResetPasswordCubit extends Cubit<ResetPasswordState> {
  final TextEditingController idController = TextEditingController();
  final AuthRepository repository;
  ResetPasswordCubit(this.repository) : super(const ResetPasswordState());

  void updateIdNumber(String value) {
    bool isActive = state.isActive;
    if (value.length >= 10) {
      isActive = true;
    } else {
      isActive = false;
    }
    print("isActive:$isActive");
    emit(state.copyWith(idNumber: value, isActive: isActive));
  }

  void updateAcceptTerms(bool value) {
    emit(state.copyWith(acceptTerms: value));
  }

  void resetPassword(String langCode) async {
    emit(state.copyWith(status: ResetPasswordStatus.loading));
    final response = await repository.forgetPassword(
      idController.text.trim(),
      langCode,
    );
    response.fold(
      (l) => emit(
        state.copyWith(
          status: ResetPasswordStatus.failure,
          errorMessage: l.message,
        ),
      ),
      (r) {
        print(r.data.otp);
        emit(
          state.copyWith(
            status: ResetPasswordStatus.success,
            resetToken: r.data.token,
          ),
        );
      },
    );
  }

  void reset() {
    emit(const ResetPasswordState());
    idController.clear();
  }

  @override
  Future<void> close() {
    idController.dispose();
    return super.close();
  }
}
