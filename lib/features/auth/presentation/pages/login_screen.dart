import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hulul/core/config/global_cubit/general_cubit.dart';
import 'package:hulul/core/helper/navigator.dart';
import 'package:hulul/core/theme/app_colors.dart';
import 'package:hulul/core/theme/app_text_styles.dart';
import 'package:hulul/core/constants/app_strings.dart';
import 'package:hulul/core/constants/app_images.dart';
import 'package:hulul/core/constants/app_icons.dart';
import 'package:hulul/core/utils/custom_toast.dart';
import 'package:hulul/features/auth/presentation/cubit/login/login_cubit.dart';
import 'package:hulul/features/auth/presentation/cubit/login/login_state.dart';
import '../../../../core/widgets/custom_text_field.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/routes/app_routes.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<LoginCubit>();
    final generalCubit = context.read<GeneralCubit>();
    return BlocListener<LoginCubit, LoginState>(
      listenWhen: (previous, current) => previous.status != current.status,
      listener: (context, state) async {
        if (state.isLoading) {
          context.showLoading();
        }

        if (state.isSuccess || state.isError || state.isRequiresOtp) {
          context.hideLoading();

          if (state.isSuccess) {
            await generalCubit.saveLoginToken(state.token!);
            context.pushNamedAndRemoveAll(AppRoutes.main);
          }

          if (state.isRequiresOtp) {
            context.pushNamed(
              AppRoutes.verify,
              arguments: {
                'nationalId': state.nationalId!,
                'isFromActive': false,
                'isFromLogin': true,
                'rememberMe': state.rememberMe,
              },
            );
          }

          if (state.isError) {
            CustomToast.showFailure(state.message!);
          }
        }
      },
      child: ColoredBox(
        color: AppColors.white,
        child: GestureDetector(
          behavior: HitTestBehavior.translucent,
          onTap: () => FocusScope.of(context).unfocus(),
          child: Stack(
            alignment: Alignment.bottomCenter,

            children: [
              SvgPicture.asset(AppIcons.backgroundElement),
              Scaffold(
                backgroundColor: AppColors.transparent,
                resizeToAvoidBottomInset: true,
                body: SingleChildScrollView(
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 40.0.w,
                      vertical: 24.h,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Image.asset(
                          AppImages.logoRed,
                          height: 100.h,
                          width: 150.w,
                          color: AppColors.primaryOrange,
                        ),
                        SvgPicture.asset(AppIcons.signInLogo),
                        SizedBox(height: 37.h),
                        RichText(
                          textAlign: TextAlign.start,
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: AppStrings.instance.signIn,
                                style:
                                    AppTextStyles.fontNotoSans25DarkOrangeBold,
                              ),
                              TextSpan(
                                text: AppStrings.instance.toYourAccount,
                                style:
                                    AppTextStyles.fontNotoSans25DarkBlackBold,
                              ),
                            ],
                          ),
                        ),

                        SizedBox(height: 32.h),
                        Text(
                          AppStrings.instance.idNumber,
                          style: AppTextStyles.fontNotoSans14DarkBlackBold,
                        ),
                        SizedBox(height: 6.h),
                        CustomTextField(
                          controller: cubit.idController,
                          maxLength: 10,
                          hintText: AppStrings.instance.enterIdNumber,
                          keyboardType: TextInputType.number,
                          onChanged: (value) {},
                        ),
                        SizedBox(height: 12.h),
                        Text(
                          AppStrings.instance.password,
                          style: AppTextStyles.fontNotoSans14DarkBlackBold,
                        ),
                        SizedBox(height: 6.h),
                        BlocBuilder<LoginCubit, LoginState>(
                          builder: (context, state) {
                            return CustomTextField(
                              controller: cubit.passwordController,
                              hintText: AppStrings.instance.passwordHint,
                              obscureText: state.obscurePassword!,
                              maxLines: 1,
                              onChanged: (value) {},
                              suffixIcon: InkWell(
                                child: SvgPicture.asset(
                                  AppIcons.eyeOn,
                                  colorFilter: ColorFilter.mode(
                                    state.obscurePassword!
                                        ? AppColors.grey
                                        : AppColors.gradientOrangeDark,
                                    BlendMode.srcIn,
                                  ),
                                ),
                                onTap:
                                    () =>
                                        context
                                            .read<LoginCubit>()
                                            .toggleNewPasswordVisibility(),
                              ),
                            );
                          },
                        ),
                        SizedBox(height: 8.h),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            BlocBuilder<LoginCubit, LoginState>(
                              builder: (context, state) {
                                return Checkbox(
                                  visualDensity: VisualDensity.compact,
                                  materialTapTargetSize:
                                      MaterialTapTargetSize.shrinkWrap,
                                  side: const BorderSide(
                                    color: AppColors.primaryOrange,
                                    width: 2,
                                  ),
                                  value: state.rememberMe,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(6.r),
                                  ),
                                  activeColor: AppColors.primaryOrange,
                                  onChanged: (value) {
                                    cubit.toggleRememberMe();
                                  },
                                );
                              },
                            ),

                            Text(
                              AppStrings.instance.rememberMe,
                              style: AppTextStyles.fontNotoSans12GreyRegular,
                            ),
                            Spacer(),
                            InkWell(
                              onTap: () {
                                context.pushNamed(AppRoutes.resetPassword);
                              },
                              child: Text(
                                AppStrings.instance.forgotPassword,
                                style: AppTextStyles.fontNotoSans12GreyRegular,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 8.h),
                        BlocBuilder<LoginCubit, LoginState>(
                          builder: (context, state) {
                            return CustomButton(
                              isActive: state.isActive,
                              text: AppStrings.instance.signIn,
                              gradientColors: AppColors.orangeGradient,
                              isLoading: false,
                              onPressed: () {
                                cubit.login(
                                  generalCubit.currentLocale.languageCode,
                                );
                              },
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
                bottomNavigationBar: BottomAppBar(
                  color: AppColors.transparent,
                  height: 50.h,
                  child: Center(
                    child: RichText(
                      text: TextSpan(
                        style: AppTextStyles.fontNotoSans10GreyExtraLight,
                        children: [
                          TextSpan(text: AppStrings.instance.dontHaveAnAccount),
                          TextSpan(
                            text: AppStrings.instance.createAccount,
                            style: AppTextStyles.fontNotoSans12OrangeRegular,
                            recognizer:
                                TapGestureRecognizer()
                                  ..onTap = () {
                                    context.pushNamed(AppRoutes.activeAccount);
                                  },
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
