import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:hulul/core/common/screen/select_location_screen.dart';
import 'package:hulul/core/config/global_cubit/general_cubit.dart';
import 'package:hulul/core/constants/app_icons.dart';
import 'package:hulul/core/constants/app_images.dart';
import 'package:hulul/core/constants/app_strings.dart';
import 'package:hulul/core/helper/navigator.dart';
import 'package:hulul/core/helper/validators.dart';
import 'package:hulul/core/routes/app_routes.dart';
import 'package:hulul/core/theme/app_colors.dart';
import 'package:hulul/core/theme/app_text_styles.dart';
import 'package:hulul/core/utils/common_build_widgets.dart';
import 'package:hulul/core/utils/custom_toast.dart';
import 'package:hulul/core/widgets/custom_dropdown_menu.dart';
import 'package:hulul/core/widgets/custom_rounded_button.dart';
import 'package:hulul/core/widgets/custom_text_field.dart';
import 'package:hulul/features/orders/data/models/tasks_response.dart';
import 'package:hulul/features/settings/presentation/cubit/peronal_info/personal_info_cubit.dart';
import 'package:hulul/features/settings/presentation/cubit/peronal_info/personal_info_state.dart';

class EditPersonalInfoScreen extends StatelessWidget {
  const EditPersonalInfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<PersonalInfoCubit>();
    final generalCubit = context.read<GeneralCubit>();
    final buildings = generalCubit.state.user?.buildings ?? [];

    return GestureDetector(
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),

      child: BlocListener<PersonalInfoCubit, PersonalInfoState>(
        listener: (context, state) async {
          if (state.isLoading) {
            showDialog(
              context: context,
              barrierDismissible: false,
              builder:
                  (context) => const Center(
                    child: CircularProgressIndicator(
                      color: AppColors.primaryOrange,
                    ),
                  ),
            );
          }
          if (state.isSuccess) {
            await generalCubit.getUser(
              generalCubit.state.token!,
              generalCubit.currentLocale.languageCode,
            );
            CustomToast.showSuccess(state.message!);
            context.popToFirst();
          }
          if (state.isError) {
            CustomToast.showFailure(state.message!);
          }
        },
        child: Scaffold(
          backgroundColor: AppColors.white,
          appBar: AppBar(
            backgroundColor: AppColors.white,
            surfaceTintColor: AppColors.white,
            title: Text(
              AppStrings.instance.personalData,
              style: AppTextStyles.fontCairo22BlackMedium,
            ),
            centerTitle: true,
            leading: IconButton(
              onPressed: () => context.pop(),
              icon: const Icon(Icons.arrow_back_ios_new),
            ),
          ),
          body: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
            child: SingleChildScrollView(
              child: Form(
                key: cubit.key,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Stack(
                        children: [
                          BlocBuilder<PersonalInfoCubit, PersonalInfoState>(
                            builder: (context, state) {
                              return Container(
                                width: 100.w,
                                height: 100.w,
                                decoration: BoxDecoration(
                                  image:
                                      state.selectedImage == null
                                          ? DecorationImage(
                                            image:
                                                generalCubit
                                                            .state
                                                            .user
                                                            ?.profilePhoto ==
                                                        null
                                                    ? AssetImage(
                                                      AppImages
                                                          .defaultProfilePicture,
                                                    )
                                                    : MemoryImage(
                                                      base64Decode(
                                                        generalCubit
                                                            .state
                                                            .user!
                                                            .profilePhoto!,
                                                      ),
                                                    ),
                                            fit: BoxFit.cover,
                                          )
                                          : DecorationImage(
                                            image: FileImage(
                                              File(state.selectedImage!.path),
                                            ),
                                            fit: BoxFit.cover,
                                          ),
                                  shape: BoxShape.circle,
                                  color: AppColors.lightOrange.withAlpha(112),
                                ),
                              );
                            },
                          ),
                          Positioned(
                            bottom: 0,
                            right: 0,
                            child: InkWell(
                              onTap: () {
                                cubit.pickImage();
                              },
                              child: Container(
                                padding: EdgeInsets.all(8.w),
                                decoration: BoxDecoration(
                                  color: AppColors.orange,
                                  shape: BoxShape.circle,
                                ),
                                child: SvgPicture.asset(AppIcons.edit),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 16.h),
                    buildTitle(AppStrings.instance.fullName),
                    SizedBox(height: 10.h),

                    CustomTextField(
                      controller: cubit.fullNameController,
                      filledColor: AppColors.background,
                      verticalPadding: 12,
                      horizontalPadding: 10,
                      isEnabled: false,
                    ),
                    SizedBox(height: 10.h),
                    buildTitle(AppStrings.instance.nationalId),
                    SizedBox(height: 10.h),
                    CustomTextField(
                      controller: cubit.notionalIdController,
                      filledColor: AppColors.background,
                      verticalPadding: 12,
                      horizontalPadding: 10,
                      isEnabled: false,
                    ),
                    SizedBox(height: 10.h),
                    buildTitle(AppStrings.instance.phoneNumber),
                    SizedBox(height: 10.h),
                    CustomTextField(
                      controller: cubit.phoneController,
                      filledColor: AppColors.background,
                      verticalPadding: 12,
                      horizontalPadding: 10,
                      isEnabled: false,
                    ),
                    SizedBox(height: 10.h),
                    buildTitle(AppStrings.instance.otherPhoneNumber),
                    SizedBox(height: 10.h),
                    CustomTextField(
                      controller: cubit.otherPhoneController,
                      filledColor: AppColors.background,
                      verticalPadding: 12,
                      hintText: AppStrings.instance.optional,
                      horizontalPadding: 10,
                    ),
                    SizedBox(height: 10.h),
                    buildTitle(AppStrings.instance.email),
                    SizedBox(height: 10.h),
                    CustomTextField(
                      validator: emailValidator,
                      controller: cubit.emailController,
                      filledColor: AppColors.background,
                      verticalPadding: 12,
                      horizontalPadding: 10,
                    ),
                    SizedBox(height: 10.h),
                    if (generalCubit.isSubUser)
                      buildTitle(AppStrings.instance.location),
                    SizedBox(height: 10.h),
                    if (generalCubit.isSubUser)
                      BlocBuilder<PersonalInfoCubit, PersonalInfoState>(
                        builder: (context, state) {
                          return Column(
                            children: [
                              CustomDropdownMenu<Building>(
                                items: buildings,
                                hint: AppStrings.instance.chooseOrderLocation,
                                itemToString: (p0) => p0.address,

                                value: state.selectedBuilding,
                                onChanged: (p0) {
                                  cubit.changeSelectedBuilding(p0);
                                },
                                backgroundColor: AppColors.background,
                                horizontalPadding: 22.w,
                              ),
                              SizedBox(height: 10.h),
                              SizedBox(
                                height: 300.h,
                                child: SelectLocationScreen(
                                  initialLatLng:
                                      state.selectedBuilding != null
                                          ? LatLng(
                                            state.selectedBuilding!.latitude,
                                            state.selectedBuilding!.longitude,
                                          )
                                          : LatLng(
                                            generalCubit
                                                    .state
                                                    .user
                                                    ?.buildings
                                                    ?.firstOrNull
                                                    ?.latitude ??
                                                0,
                                            generalCubit
                                                    .state
                                                    .user
                                                    ?.buildings
                                                    ?.firstOrNull
                                                    ?.longitude ??
                                                0,
                                          ),
                                ),
                              ),
                            ],
                          );
                        },
                      ),

                    SizedBox(height: 10.h),
                  ],
                ),
              ),
            ),
          ),
          bottomNavigationBar: BottomAppBar(
            color: AppColors.white,
            child: CustomRoundedButton(
              backgroundColor: AppColors.gradientOrangeDark,
              textColor: AppColors.white,
              title: AppStrings.instance.saveChanges,
              onTap: () {
                cubit.updateProfile(
                  context.read<GeneralCubit>().state.token!,
                  context.read<GeneralCubit>().currentLocale.languageCode,
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
