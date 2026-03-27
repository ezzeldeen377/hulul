import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hulul/core/utils/image_pick_helper.dart';
import 'package:hulul/features/auth/data/models/login_response.dart';
import 'package:hulul/features/auth/data/repositories/auth_repository.dart';
import 'package:hulul/features/orders/data/models/tasks_response.dart';
import 'package:hulul/features/settings/presentation/cubit/peronal_info/personal_info_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class PersonalInfoCubit extends Cubit<PersonalInfoState> {
  PersonalInfoCubit(this.repository) : super(PersonalInfoState());
  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController notionalIdController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController otherPhoneController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController locationController = TextEditingController();

  final GlobalKey<FormState> key = GlobalKey<FormState>();

  final AuthRepository repository;
  void initializeDefaultBuilding(List<Building> buildings) {
    if (state.selectedBuilding == null && buildings.isNotEmpty) {
      emit(state.copyWith(selectedBuilding: buildings.first));
    }
  }

  Future<void> pickImage() async {
    final image = await ImagePickHelper.pickImageFromGallery();
    if (image != null) {
      emit(state.copyWith(selectedImage: image));
    }
  }

  void changeSelectedBuilding(Building? building) {
    emit(state.copyWith(selectedBuilding: building));
  }

  void initializeUserData(UserModel user) {
    fullNameController.text = user.name;
    notionalIdController.text = user.nationalId;
    phoneController.text = user.phone;
    emailController.text = user.email ?? "";
    otherPhoneController.text = user.phone2 ?? "";
    emit(state.copyWith(user: user));
  }

  Future<void> updateProfile(String token, String langCode) async {
    emit(state.copyWith(status: PersonalInfoStatus.loading));
    final response = await repository.updateProfile(
      token,
      updateUser()!,
      langCode,
      state.selectedImage,
    );
    response.fold(
      (l) => emit(
        state.copyWith(status: PersonalInfoStatus.error, message: l.message),
      ),
      (r) {
        emit(
          state.copyWith(
            status: PersonalInfoStatus.success,
            user: r.data,
            message: r.message,
          ),
        );
      },
    );
  }

  UserModel? updateUser() {
    return state.user?.copyWith(
      phone: phoneController.text.trim(),
      email: emailController.text.trim(),
      phone2: otherPhoneController.text.trim(),
    );
  }

  @override
  Future<void> close() async {
    fullNameController.dispose();
    notionalIdController.dispose();
    phoneController.dispose();
    otherPhoneController.dispose();
    emailController.dispose();
    locationController.dispose();
    super.close();
  }
}
