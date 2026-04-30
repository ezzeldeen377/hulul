import 'package:bloc/bloc.dart';
import 'package:flutter/widgets.dart';
import 'package:hulul/features/auth/data/repositories/auth_repository.dart';
import 'package:hulul/features/auth/presentation/cubit/verify/verify_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class VerifyCubit extends Cubit<VerifyState> {
  VerifyCubit(this.repository) : super(const VerifyState());
  final AuthRepository repository;
  final TextEditingController pinController = TextEditingController();
  final focusNode = FocusNode();
  final formKey = GlobalKey<FormState>();

  void init(String nationalId, bool? isFromActive) {
    if (nationalId.isEmpty) {
      emit(
        state.copyWith(
          status: VerifyStatus.error,
          message: 'National ID cannot be empty',
        ),
      );
      return;
    }
    emit(state.copyWith(nationalId: nationalId, isFromActive: isFromActive));
  }

  /// Called when navigating from LoginScreen after requiresOtp response.
  void initFromLogin({
    required String nationalId,
    required bool isFromLogin,
    required bool rememberMe,
  }) {
    emit(
      state.copyWith(
        nationalId: nationalId,
        isFromLogin: true,
        rememberMe: rememberMe,
        isFromActive: isFromLogin,
      ),
    );
  }

  void verifyCode(String langCode) async {
    emit(state.copyWith(status: VerifyStatus.loading));

    final response = await repository.verifyCode(
      state.nationalId,
      pinController.text.trim(),
      langCode,
    );
    response.fold(
      (l) {
        emit(state.copyWith(status: VerifyStatus.error, message: l.message));
      },
      (r) async {
        emit(
          state.copyWith(status: VerifyStatus.success, message: r.message),
        );
      },
    );
  }

  Future<void> verifyAfterLogin(String langCode) async {
    emit(state.copyWith(status: VerifyStatus.loading));
    final response = await repository.verifyAfterLogin(
      state.nationalId,
      pinController.text.trim(),
      langCode,
    );
    response.fold(
      (l) {
        emit(state.copyWith(status: VerifyStatus.error, message: l.message));
      },
      (r) {
        emit(
          state.copyWith(status: VerifyStatus.loginSuccess, token: r.token),
        );
      },
    );
  }

  @override
  Future<void> close() {
    pinController.dispose();
    focusNode.dispose();
    return super.close();
  }
}
