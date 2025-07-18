import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hulul/features/auth/data/repositories/auth_repository.dart';
import 'package:injectable/injectable.dart';

part 'change_password_state.dart';

@injectable
class ChangePasswordCubit extends Cubit<ChangePasswordState> {
  ChangePasswordCubit(this.repository) : super(const ChangePasswordState());
  final AuthRepository repository;
  final TextEditingController curreentPasswordController =
      TextEditingController();
  final TextEditingController newPasswordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  final GlobalKey<FormState> key = GlobalKey<FormState>();

  initNationalId(String nationalId, bool? isFromActive) {
    emit(state.copyWith(nationalId: nationalId, isFromActive: isFromActive));
  }

  Future<void> changePassword(String token) async {
    emit(state.copyWith(status: ChangePasswordStatus.loading));
    final response = await repository.changePassword(
      curreentPasswordController.text.trim(),
      newPasswordController.text.trim(),
      confirmPasswordController.text.trim(),
      token,
    );
    response.fold(
      (l) => emit(
        state.copyWith(
          status: ChangePasswordStatus.failure,
          message: l.message,
        ),
      ),
      (r) {
        emit(
          state.copyWith(
            status: ChangePasswordStatus.passwordUpdated,
            message: r.message,
          ),
        );
      },
    );
  }

  void newPasswordChanged(String password) {
    emit(
      state.copyWith(
        newPassword: password,
        isPasswordEightCharacters: password.length >= 8,
        hasPasswordOneCapitalLetter: RegExp(r'[A-Z]').hasMatch(password),
      ),
    );
  }

  void retypePasswordChanged(String password) {
    emit(state.copyWith(retypePassword: password));
  }

  void currentPasswordChanged(String password) {
    emit(state.copyWith(currentPassword: password));
  }

  void toggleCurrentPasswordVisibility() {
    emit(state.copyWith(obscureCurrentPassword: !state.obscureCurrentPassword));
  }

  void toggleNewPasswordVisibility() {
    emit(state.copyWith(obscureNewPassword: !state.obscureNewPassword));
  }

  void toggleRetypePasswordVisibility() {
    emit(state.copyWith(obscureRetypePassword: !state.obscureRetypePassword));
  }

  bool _validatePasswords() {
    if (state.newPassword.isEmpty || state.retypePassword.isEmpty) {
      emit(
        state.copyWith(
          status: ChangePasswordStatus.failure,
          message: 'Passwords cannot be empty.',
        ),
      );
      return false;
    }
    if (!state.isPasswordEightCharacters) {
      emit(
        state.copyWith(
          status: ChangePasswordStatus.failure,
          message: 'Password must be at least 8 characters.',
        ),
      );
      return false;
    }
    if (!state.hasPasswordOneCapitalLetter) {
      emit(
        state.copyWith(
          status: ChangePasswordStatus.failure,
          message: 'Password must contain a capital letter.',
        ),
      );
      return false;
    }
    if (state.newPassword != state.retypePassword) {
      emit(
        state.copyWith(
          status: ChangePasswordStatus.failure,
          message: 'Passwords do not match.',
        ),
      );
      return false;
    }
    return true;
  }

  Future<void> saveNewPassword(String token) async {
    if (!_validatePasswords()) return;

    emit(state.copyWith(status: ChangePasswordStatus.loading));
    // Simulate network request

    await changePassword(token);
  }
}
