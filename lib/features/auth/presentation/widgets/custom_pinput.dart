import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul/core/config/global_cubit/general_cubit.dart';
import 'package:hulul/core/constants/app_strings.dart';
import 'package:hulul/core/helper/navigator.dart';
import 'package:hulul/core/routes/app_routes.dart';
import 'package:hulul/core/theme/app_colors.dart';
import 'package:hulul/core/theme/app_text_styles.dart';
import 'package:hulul/core/utils/custom_toast.dart';
import 'package:hulul/core/widgets/custom_button.dart';
import 'package:hulul/features/auth/presentation/cubit/active_account/active_account_cubit.dart';
import 'package:hulul/features/auth/presentation/cubit/edit_profile/edit_profile_cubit.dart';
import 'package:hulul/features/auth/presentation/cubit/verify/verify_cubit.dart';
import 'package:hulul/features/auth/presentation/cubit/verify/verify_state.dart';
import 'package:pinput/pinput.dart';

class RoundedWithCustomCursor extends StatelessWidget {
  const RoundedWithCustomCursor({super.key});

  @override
  Widget build(BuildContext context) {
    final defaultPinTheme = PinTheme(
      width: 56,
      height: 56,
      textStyle: AppTextStyles.fontNotoSans22DarkBlackBold.copyWith(
        color: AppColors.deepblue,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.primaryOrange.withAlpha(100)),
      ),
    );
    final cubit = context.read<VerifyCubit>();
    final generalCubit = context.read<GeneralCubit>();

    return BlocListener<VerifyCubit, VerifyState>(
      listener: (context, state) async {
        if (state.isSuccess) {
          CustomToast.showSuccess(state.message);

          context.pushReplacementNamed(
            AppRoutes.successVerify,
            arguments: context.read<VerifyCubit>(),
          );
        }
        if (state.isLoginSuccess) {
          await generalCubit.saveLoginToken(state.token!);
          context.pushNamedAndRemoveAll(AppRoutes.main);
        }
        if (state.isError) {
          CustomToast.showFailure(state.message);
          cubit.formKey.currentState?.validate();
        }
      },
      child: Form(
        key: cubit.formKey,
        child: Column(
          children: [
            BlocBuilder<VerifyCubit, VerifyState>(
              builder: (context, state) {
                return Directionality(
                  textDirection: TextDirection.ltr,
                  child: Pinput(
                    length: 6,
                    controller: cubit.pinController,
                    focusNode: cubit.focusNode,
                    defaultPinTheme: defaultPinTheme,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return AppStrings.instance.enterOtp;
                      }
                      if (state.isError) {
                        return AppStrings.instance.otpIsIncorrect;
                      }
                      return null;
                    },
                    hapticFeedbackType: HapticFeedbackType.lightImpact,
                    onCompleted: (pin) {
                      if (cubit.formKey.currentState!.validate()) {
                        if (state.isFromLogin) {
                          cubit.verifyAfterLogin(
                            generalCubit.currentLocale.languageCode,
                          );
                        } else {
                          cubit.verifyCode(
                            generalCubit.currentLocale.languageCode,
                          );
                        }
                      }
                    },
                    onChanged: (value) {
                      debugPrint('onChanged: $value');
                    },
                    cursor: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Container(
                          margin: const EdgeInsets.only(bottom: 9),
                          width: 22,
                          height: 1,
                          color: AppColors.primaryOrange,
                        ),
                      ],
                    ),
                    focusedPinTheme: defaultPinTheme.copyWith(
                      decoration: defaultPinTheme.decoration!.copyWith(
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: AppColors.primaryOrange,
                          width: 1.5,
                        ),
                      ),
                    ),
                    submittedPinTheme: defaultPinTheme.copyWith(
                      decoration: defaultPinTheme.decoration!.copyWith(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(19),
                        border: Border.all(
                          color: AppColors.primaryOrange,
                          width: 1.5,
                        ),
                      ),
                    ),
                    errorPinTheme: defaultPinTheme.copyBorderWith(
                      border: Border.all(color: AppColors.error, width: 1.5),
                    ),
                  ),
                );
              },
            ),
            SizedBox(height: 20.h),
            Text(
              AppStrings.instance.minimumLenght,
              style: AppTextStyles.fontNotoSans10GreyExtraLight,
            ),
            SizedBox(height: 100.h),
            BlocBuilder<VerifyCubit, VerifyState>(
              builder: (context, state) {
                print(state.isFromLogin);

                return CustomButton(
                  gradientColors: AppColors.orangeGradient,
                  text: AppStrings.instance.verificationTitle,
                  isActive: true, // Add logic as needed
                  onPressed: () {
                    if (cubit.formKey.currentState!.validate()) {
                      if (state.isFromLogin) {
                        cubit.verifyAfterLogin(
                          generalCubit.currentLocale.languageCode,
                        );
                      } else {
                        cubit.verifyCode(
                          generalCubit.currentLocale.languageCode,
                        );
                      }
                    }
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
