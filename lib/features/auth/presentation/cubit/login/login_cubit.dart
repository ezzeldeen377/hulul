import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hulul/features/auth/data/repositories/auth_repository.dart';
import 'package:hulul/features/auth/presentation/cubit/login/login_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class LoginCubit extends Cubit<LoginState> {
  LoginCubit(this.repository) : super(LoginState()) {
    _listenToTextFields();
  }


  final AuthRepository repository;
  final TextEditingController idController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  void _listenToTextFields() {
    void checkFields() {
      if (idController.text.isNotEmpty && passwordController.text.isNotEmpty) {
        emit(state.copyWith(isActive: true));
      } else {
        emit(state.copyWith(isActive: false));
      }
    }

    idController.addListener(checkFields);
    passwordController.addListener(checkFields);
  }

  Future<void> login(String langCode) async {
    emit(state.copyWith(status: LoginStatus.loading));
    final response = await repository.login(
      idController.text.trim(),
      passwordController.text.trim(),
      state.rememberMe!,
      langCode,
    );
    response.fold(
      (l) =>
          emit(state.copyWith(status: LoginStatus.error, message: l.message)),
      (r) {
        if (r.requiresOtp) {
          emit(state.copyWith(
            status: LoginStatus.requiresOtp,
            nationalId: idController.text.trim(),
          ));
        } else {
          emit(state.copyWith(
            status: LoginStatus.success,
            user: r.data,
            token: r.token,
          ));
        }
      },
    );
  }
void toggleNewPasswordVisibility() {
    emit(state.copyWith(obscurePassword: !state.obscurePassword!));
  }
  void toggleRememberMe() {
    emit(state.copyWith(rememberMe: !state.rememberMe!));
  }

  @override
  void emit(LoginState state) {
    if (!isClosed) {
      super.emit(state);
    }
  }

  @override
  Future<void> close() async {
    idController.dispose();
    passwordController.dispose();
    return super.close();
  }
}
