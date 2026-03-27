import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hulul/core/config/global_cubit/general_cubit.dart';
import 'package:hulul/core/constants/app_icons.dart';
import 'package:hulul/core/constants/app_strings.dart';
import 'package:hulul/core/helper/navigator.dart';
import 'package:hulul/core/routes/app_routes.dart';
import 'package:hulul/core/theme/app_colors.dart';
import 'package:hulul/core/theme/app_text_styles.dart';
import 'package:hulul/core/utils/custom_toast.dart';
import 'package:hulul/core/widgets/custom_button.dart';
import 'package:hulul/core/widgets/custom_text_field.dart';
import 'package:hulul/features/auth/presentation/cubit/edit_profile/edit_profile_cubit.dart';
import 'package:hulul/features/auth/presentation/cubit/edit_profile/edit_profile_state.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  @override
  Widget build(BuildContext context) {
    final cubit = context.read<EditProfileCubit>();
    final generalCubit = context.read<GeneralCubit>();

    return BlocListener<EditProfileCubit, EditProfileState>(
      listener: (context, state) {
        if (state.isSuccess) {
          CustomToast.showSuccess(state.message);
          context.pushNamedAndRemoveAll(AppRoutes.login);
        }
        if (state.isError) {
          CustomToast.showFailure(state.message);
        }
      },
      child: GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: () => FocusScope.of(context).unfocus(),
        child: Scaffold(
          backgroundColor: AppColors.white,
          appBar: AppBar(
            backgroundColor: AppColors.white,
            surfaceTintColor: AppColors.white,
            elevation: 0,
            leading: IconButton(
              icon: const Icon(
                Icons.arrow_back_ios,
                color: AppColors.darkBlack,
              ),
              onPressed: () => Navigator.of(context).pop(),
            ),
            title: Text(
              AppStrings.instance.editProfileTitle,
              style: AppTextStyles.fontNotoSans20DarkBlackBold,
            ),
            centerTitle: true,
          ),
          body: SingleChildScrollView(
            padding: EdgeInsets.all(16.w),
            child: BlocBuilder<EditProfileCubit, EditProfileState>(
              builder: (context, state) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Profile Image Section
                    Center(
                      child: Stack(
                        children: [
                          BlocBuilder<EditProfileCubit, EditProfileState>(
                            builder: (context, state) {
                              return Container(
                                width: 100.w,
                                height: 100.w,
                                decoration: BoxDecoration(
                                  image:
                                      state.selectedImage != null
                                          ? DecorationImage(
                                            image: FileImage(
                                              File(state.selectedImage!.path),
                                            ),
                                            fit: BoxFit.cover,
                                          )
                                          : state.user?.profilePhoto != null
                                          ? DecorationImage(
                                            image: NetworkImage(
                                              state.user!.profilePhoto!,
                                            ),
                                            fit: BoxFit.cover,
                                          )
                                          : null,
                                  shape: BoxShape.circle,
                                  color: AppColors.lightOrange.withAlpha(112),
                                ),
                                child:
                                    (state.selectedImage == null &&
                                            state.user?.profilePhoto == null)
                                        ? Padding(
                                          padding: EdgeInsets.all(20.w),
                                          child: SvgPicture.asset(
                                            AppIcons.user,
                                            colorFilter: const ColorFilter.mode(
                                              AppColors.orange,
                                              BlendMode.srcIn,
                                            ),
                                          ),
                                        )
                                        : null,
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

                    SizedBox(height: 32.h),

                    // Full Name Field
                    Text(
                      AppStrings.instance.fullName,
                      style: AppTextStyles.fontNotoSans14DarkBlackBold,
                    ),
                    SizedBox(height: 8.h),
                    CustomTextField(
                      controller: cubit.fullNameController,
                      isEnabled: false,
                      hintText: AppStrings.instance.fullNameHint,
                      prefixIcon: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 10.h,
                          vertical: 15.w,
                        ),
                        child: SvgPicture.asset(
                          AppIcons.user,
                          width: 24.w,
                          height: 24.h,
                        ),
                      ),
                    ),

                    SizedBox(height: 16.h),

                    // ID Number Field
                    Text(
                      AppStrings.instance.idNumber,
                      style: AppTextStyles.fontNotoSans14DarkBlackBold,
                    ),
                    SizedBox(height: 8.h),
                    CustomTextField(
                      controller: cubit.idNumberController,
                      isEnabled: false,
                      hintText: AppStrings.instance.idNumberHint,
                      prefixIcon: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 10.h,
                          vertical: 15.w,
                        ),
                        child: SvgPicture.asset(
                          AppIcons.id,
                          width: 24.w,
                          height: 24.h,
                        ),
                      ),
                      keyboardType: TextInputType.number,
                    ),

                    SizedBox(height: 16.h),

                    // Mobile Number Field
                    Text(
                      AppStrings.instance.mobileNumber,
                      style: AppTextStyles.fontNotoSans14DarkBlackBold,
                    ),
                    SizedBox(height: 8.h),
                    CustomTextField(
                      isEnabled: false,
                      controller: cubit.mobileController,
                      hintText: AppStrings.instance.mobileNumberHint,
                      prefixIcon: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 10.h,
                          vertical: 15.w,
                        ),
                        child: SvgPicture.asset(
                          AppIcons.phone,
                          width: 24.w,
                          height: 24.h,
                        ),
                      ),
                      keyboardType: TextInputType.phone,
                    ),

                    SizedBox(height: 16.h),

                    // Email Field
                    Text(
                      AppStrings.instance.email,
                      style: AppTextStyles.fontNotoSans14DarkBlackBold,
                    ),
                    SizedBox(height: 8.h),
                    CustomTextField(
                      controller: cubit.emailController,
                      hintText: AppStrings.instance.emailHint,
                      prefixIcon: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 10.h,
                          vertical: 15.w,
                        ),
                        child: SvgPicture.asset(
                          AppIcons.email,
                          width: 24.w,
                          height: 24.h,
                        ),
                      ),
                      keyboardType: TextInputType.emailAddress,
                    ),

                    SizedBox(height: 32.h),

                    // Update Button
                    CustomButton(
                      text: AppStrings.instance.updateAccount,
                      gradientColors: AppColors.orangeGradient,
                      onPressed: () {
                        cubit.updateProfile(
                          generalCubit.currentLocale.languageCode,
                        );
                      },
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
