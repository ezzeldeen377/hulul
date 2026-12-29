import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hulul/core/constants/app_icons.dart';
import 'package:hulul/core/constants/app_strings.dart';
import 'package:hulul/core/helper/navigator.dart';
import 'package:hulul/core/theme/app_colors.dart';
import 'package:hulul/core/theme/app_text_styles.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hulul/core/config/global_cubit/general_cubit.dart';
import 'package:hulul/core/config/global_cubit/general_state.dart';
import 'package:hulul/core/utils/custom_toast.dart';
import 'package:hulul/core/routes/app_routes.dart';
import 'package:hulul/core/widgets/custom_button.dart';

class ConfirmDeleteAccountDialog extends StatelessWidget {
  const ConfirmDeleteAccountDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppColors.white,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 13.w, vertical: 17.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgPicture.asset(
              AppIcons.danger,
              width: 60.w,
              height: 60.h,
              colorFilter: ColorFilter.mode(
                AppColors.gradientOrangeDark,
                BlendMode.srcIn,
              ),
            ),
            SizedBox(height: 13.h),
            Text(
              AppStrings.instance.areYouSureDeleteAccount,
              style: AppTextStyles.fontCairo14DarkBlueBold,
            ),

            SizedBox(height: 13.h),
            Row(
              children: [
                Expanded(
                  child: CustomButton(
                    text: AppStrings.instance.cancel,
                    onPressed: () {
                      context.pop();
                    },
                    isActive: false,
                    height: 42.h,
                  ),
                ),
                SizedBox(width: 24.w),
                Expanded(
                  child: BlocConsumer<GeneralCubit, GeneralState>(
                    listener: (context, state) {
                      if (state.isAccountDeleted) {
                        context.pop();
                        CustomToast.showSuccess(
                            state.errorMessage ?? "Account deleted");
                        final generalCubit = context.read<GeneralCubit>();
                        generalCubit.deleteLoginToken();
                        context.pushNamedAndRemoveAll(AppRoutes.login);
                      } else if (state.isFailure) {
                        CustomToast.showFailure(
                            state.errorMessage ?? "Error occurred");
                      }
                    },
                    builder: (context, state) {
                      return CustomButton(
                        text: AppStrings.instance.contiune,
                        onPressed: state.status == GeneralStatus.loading
                            ? null
                            : () {
                                final generalCubit = context.read<GeneralCubit>();
                                final token = generalCubit.state.token ?? '';
                                final langCode =
                                    generalCubit.isArabic ? 'ar' : 'en';
                                generalCubit.deactivateAccount(token, langCode);
                              },
                        gradientColors: AppColors.primaryGradient,
                        isLoading: state.status == GeneralStatus.loading,
                        height: 42.h,
                      );
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
