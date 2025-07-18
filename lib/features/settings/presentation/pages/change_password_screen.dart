import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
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
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hulul/features/auth/presentation/cubit/create_password/create_password_cubit.dart'
    hide PasswordValidationStatus; // Import the Cubit
import 'package:fluttertoast/fluttertoast.dart';
import 'package:hulul/features/settings/presentation/cubit/change_password/change_password_cubit.dart';

class ChangePasswordScreen extends StatelessWidget {
  const ChangePasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final generalCubit = context.read<GeneralCubit>();
    final cubit = context.read<ChangePasswordCubit>();
    return BlocListener<ChangePasswordCubit, ChangePasswordState>(
      listener: (context, state) {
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
        if (state.isPasswordUpdated) {
          CustomToast.showSuccess(state.message!);
          context.popToFirst(); // Navigate to the next screen
        }
        if (state.isFailure) {
          CustomToast.showFailure(state.message!);
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.white,
        appBar: AppBar(
          backgroundColor: AppColors.white,
          surfaceTintColor: AppColors.white,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios, color: AppColors.darkBlack),
            onPressed: () => Navigator.of(context).pop(),
          ),
          title: Text(
            AppStrings.instance.createPasswordTitle,
            style: AppTextStyles.fontNotoSans20DarkBlackBold,
          ),
          centerTitle: true,
        ),
        body: GestureDetector(
          onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
          child: SafeArea(
            child: BlocBuilder<ChangePasswordCubit, ChangePasswordState>(
              builder: (context, state) {
                return SingleChildScrollView(
                  padding: EdgeInsets.symmetric(
                    horizontal: 24.w,
                    vertical: 20.h,
                  ),
                  child: Form(
                    key: cubit.key,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          AppStrings.instance.currentPassword,
                          style: AppTextStyles.fontNotoSans14DarkBlackBold,
                        ),
                        SizedBox(height: 8.h),
                        CustomTextField(
                          controller: cubit.curreentPasswordController,
                          hintText: '********',
                          obscureText: state.obscureCurrentPassword,
                          maxLines: 1,
                          keyboardType: TextInputType.visiblePassword,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return AppStrings.instance.pleaseEnterPassword;
                            }

                            return null;
                          },
                          onChanged:
                              (value) => context
                                  .read<ChangePasswordCubit>()
                                  .currentPasswordChanged(value),
                          suffixIcon: InkWell(
                            child: SvgPicture.asset(
                              AppIcons.eyeOn,
                              colorFilter: ColorFilter.mode(
                                state.obscureCurrentPassword
                                    ? AppColors.grey
                                    : AppColors.gradientOrangeDark,
                                BlendMode.srcIn,
                              ),
                            ),
                            onTap:
                                () =>
                                    context
                                        .read<ChangePasswordCubit>()
                                        .toggleCurrentPasswordVisibility(),
                          ),
                        ),
                        SizedBox(height: 10.h),
                        Text(
                          AppStrings.instance.newPassword,
                          style: AppTextStyles.fontNotoSans14DarkBlackBold,
                        ),
                        SizedBox(height: 8.h),
                        CustomTextField(
                          controller: cubit.newPasswordController,
                          hintText: '********',
                          obscureText: state.obscureNewPassword,
                          maxLines: 1,
                          keyboardType: TextInputType.visiblePassword,
                          onChanged:
                              (value) => context
                                  .read<ChangePasswordCubit>()
                                  .newPasswordChanged(value),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return AppStrings.instance.pleaseEnterPassword;
                            }
                            if (!state.hasPasswordOneCapitalLetter) {
                              return AppStrings.instance.passwordRuleCapital;
                            }
                            if (!state.isPasswordEightCharacters) {
                              return AppStrings.instance.passwordRuleLength;
                            }
                            return null;
                          },
                          suffixIcon: InkWell(
                            child: SvgPicture.asset(
                              AppIcons.eyeOn,
                              colorFilter: ColorFilter.mode(
                                state.obscureNewPassword
                                    ? AppColors.grey
                                    : AppColors.gradientOrangeDark,
                                BlendMode.srcIn,
                              ),
                            ),
                            onTap:
                                () =>
                                    context
                                        .read<ChangePasswordCubit>()
                                        .toggleNewPasswordVisibility(),
                          ),
                        ),
                        SizedBox(height: 10.h),
                        _buildPasswordRequirement(
                          text: AppStrings.instance.passwordRuleLength,
                          isValid: state.isPasswordEightCharacters,
                        ),
                        SizedBox(height: 5.h),
                        _buildPasswordRequirement(
                          text: AppStrings.instance.passwordRuleCapital,
                          isValid: state.hasPasswordOneCapitalLetter,
                        ),
                        SizedBox(height: 20.h),
                        Text(
                          AppStrings.instance.retypeNewPassword,
                          style: AppTextStyles.fontNotoSans14DarkBlackBold,
                        ),
                        SizedBox(height: 8.h),
                        CustomTextField(
                          controller: cubit.confirmPasswordController,
                          hintText: '********',
                          maxLines: 1,
                          obscureText: state.obscureRetypePassword,
                          keyboardType: TextInputType.visiblePassword,
                          onChanged:
                              (value) => context
                                  .read<ChangePasswordCubit>()
                                  .retypePasswordChanged(value),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return AppStrings.instance.retypePassword;
                            }
                            if (value != state.newPassword) {
                              return AppStrings.instance.passwordDoesNotMatch;
                            }
                            return null;
                          },
                          suffixIcon: InkWell(
                            child: SvgPicture.asset(
                              AppIcons.eyeOn,
                              colorFilter: ColorFilter.mode(
                                state.obscureRetypePassword
                                    ? AppColors.grey
                                    : AppColors.gradientOrangeDark,
                                BlendMode.srcIn,
                              ),
                            ),
                            onTap:
                                () =>
                                    context
                                        .read<ChangePasswordCubit>()
                                        .toggleRetypePasswordVisibility(),
                          ),
                        ),
                        SizedBox(height: 40.h),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ),
        bottomNavigationBar:
            BlocBuilder<ChangePasswordCubit, ChangePasswordState>(
              builder: (context, state) {
                return Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 24.w,
                    vertical: 36.h,
                  ),
                  child: CustomButton(
                    text: AppStrings.instance.changePassword,
                    onPressed: () {
                      if (cubit.key.currentState!.validate()) {
                        context.read<ChangePasswordCubit>().saveNewPassword(
                          generalCubit.state.token!,
                        );
                      }
                    },
                    gradientColors: AppColors.orangeGradient,
                    isActive: true,
                    isLoading: state.isLoading,
                  ),
                );
              },
            ),
      ),
    );
  }

  Widget _buildPasswordRequirement({
    required String text,
    required bool isValid,
  }) {
    return Row(
      children: [
        Icon(
          isValid
              ? Icons.check
              : Icons
                  .close, // Consider using a checkmark SVG if available for consistency
          color: isValid ? AppColors.orange : AppColors.grey,
          size: 16.sp,
        ),
        SizedBox(width: 8.w),
        Text(
          text,
          style: AppTextStyles.fontNotoSans10GreyExtraLight.copyWith(
            decoration:
                isValid ? TextDecoration.lineThrough : TextDecoration.none,
            decorationColor: AppColors.orange,
            color: isValid ? AppColors.orange : AppColors.grey,
          ),
        ),
      ],
    );
  }
}
