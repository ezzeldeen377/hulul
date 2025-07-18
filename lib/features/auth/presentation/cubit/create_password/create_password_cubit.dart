import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hulul/features/auth/data/repositories/auth_repository.dart';
import 'package:injectable/injectable.dart';

part 'create_password_state.dart';

@injectable
class CreatePasswordCubit extends Cubit<CreatePasswordState> {
  CreatePasswordCubit(this.repository) : super(const CreatePasswordState());
  final AuthRepository repository;

  initNationalId(String nationalId, bool? isFromActive) {
    emit(state.copyWith(nationalId: nationalId, isFromActive: isFromActive));
  }

  Future<void> createPassword(String langCode) async {
    emit(state.copyWith(status: PasswordValidationStatus.loading));
    final response = await repository.createPassword(
      state.nationalId!,
      state.newPassword,
      langCode,
    );
    response.fold(
      (l) => emit(
        state.copyWith(
          status: PasswordValidationStatus.failure,
          message: l.message,
        ),
      ),
      (r) {
        emit(
          state.copyWith(
            status: PasswordValidationStatus.success,
            message: r.message,
          ),
        );
      },
    );
  }

  void newPasswordChanged(String value) {
    final isPasswordEightCharacters = value.length >= 8;
    final hasPasswordOneCapitalLetter = value.contains(RegExp(r'[A-Z]'));
    emit(
      state.copyWith(
        newPassword: value,
        isPasswordEightCharacters: isPasswordEightCharacters,
        hasPasswordOneCapitalLetter: hasPasswordOneCapitalLetter,
        status: PasswordValidationStatus.initial, // Reset status on change
      ),
    );
  }

  void retypePasswordChanged(String value) {
    emit(
      state.copyWith(
        retypePassword: value,
        status: PasswordValidationStatus.initial, // Reset status on change
      ),
    );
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
          status: PasswordValidationStatus.failure,
          message: 'Passwords cannot be empty.',
        ),
      );
      return false;
    }
    if (!state.isPasswordEightCharacters) {
      emit(
        state.copyWith(
          status: PasswordValidationStatus.failure,
          message: 'Password must be at least 8 characters.',
        ),
      );
      return false;
    }
    if (!state.hasPasswordOneCapitalLetter) {
      emit(
        state.copyWith(
          status: PasswordValidationStatus.failure,
          message: 'Password must contain a capital letter.',
        ),
      );
      return false;
    }
    if (state.newPassword != state.retypePassword) {
      emit(
        state.copyWith(
          status: PasswordValidationStatus.failure,
          message: 'Passwords do not match.',
        ),
      );
      return false;
    }
    return true;
  }

  Future<void> saveNewPassword(String langCode) async {
    if (!_validatePasswords()) return;

    emit(state.copyWith(status: PasswordValidationStatus.loading));
    // Simulate network request

    await createPassword(langCode);
  }
}
