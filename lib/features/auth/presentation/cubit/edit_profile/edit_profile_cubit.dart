import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hulul/core/utils/image_pick_helper.dart';
import 'package:hulul/features/auth/data/models/login_response.dart';
import 'package:hulul/features/auth/data/repositories/auth_repository.dart';
import 'package:hulul/features/auth/presentation/cubit/edit_profile/edit_profile_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class EditProfileCubit extends Cubit<EditProfileState> {
  final AuthRepository repository;
  EditProfileCubit(this.repository) : super(EditProfileState());

  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController idNumberController = TextEditingController();
  final TextEditingController mobileController = TextEditingController();
  final TextEditingController emailController = TextEditingController();

  Future<void> login(
    String nationalId,
    String password,
    String langCode,
  ) async {
    emit(state.copyWith(status: EditProfileStatus.loading));
    final response = await repository.login(
      nationalId,
      password,
      false,
      langCode,
    );
    response.fold(
      (l) => emit(
        state.copyWith(status: EditProfileStatus.error, message: l.message),
      ),
      (r) {
        emit(
          state.copyWith(
            status: EditProfileStatus.loggedIn,
            user: r.data,
            token: r.token,
          ),
        );
        initTextField();
      },
    );
  }

  Future<void> pickImage() async {
    final image = await ImagePickHelper.pickImageFromGallery();
    if (image != null) {
      emit(state.copyWith(selectedImage: image));
    }
  }

  Future<void> updateProfile(String langCode) async {
    try {
      emit(state.copyWith(status: EditProfileStatus.loading));
      final response = await repository.updateProfile(
        state.token,
        updateUser()!,
        langCode,
        state.selectedImage,
      );
      response.fold(
        (l) => emit(
          state.copyWith(status: EditProfileStatus.error, message: l.message),
        ),
        (r) {
          emit(
            state.copyWith(
              status: EditProfileStatus.success,
              user: r.data,
              message: r.message,
            ),
          );
        },
      );
    } catch (e, trace) {
      debugPrint('Error updating profile: $e');
      debugPrint('Trace: $trace');
      emit(
        state.copyWith(status: EditProfileStatus.error, message: e.toString()),
      );
    }
  }

  initTextField() {
    fullNameController.text = state.user?.name ?? "";
    idNumberController.text = state.user?.nationalId ?? "";
    mobileController.text = state.user?.phone ?? "";
    emailController.text = state.user?.email ?? "";
  }

  UserModel? updateUser() {
    return state.user?.copyWith(
      phone: mobileController.text,
      email: emailController.text,
    );
  }

  @override
  Future<void> close() async {
    fullNameController.dispose();
    idNumberController.dispose();
    mobileController.dispose();
    emailController.dispose();
    super.close();
  }
}
