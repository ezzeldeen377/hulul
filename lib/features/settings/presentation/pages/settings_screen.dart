import 'dart:convert';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hulul/core/config/global_cubit/general_cubit.dart';
import 'package:hulul/core/config/global_cubit/general_state.dart';
import 'package:hulul/core/constants/app_icons.dart';
import 'package:hulul/core/constants/app_images.dart';
import 'package:hulul/core/constants/app_strings.dart';
import 'package:hulul/core/helper/navigator.dart';
import 'package:hulul/core/routes/app_routes.dart';
import 'package:hulul/core/theme/app_colors.dart';
import 'package:hulul/core/theme/app_text_styles.dart';
import 'package:hulul/core/utils/custom_toast.dart';
import 'package:hulul/core/widgets/custom_app_bar.dart';
import 'package:hulul/features/main/presentation/widgets/out_of_insurance_dialog.dart';
import 'package:hulul/features/settings/presentation/widgets/settings/choose_language_bottom_sheet.dart';
import 'package:hulul/features/settings/presentation/widgets/settings/confirm_delete_account_dialog.dart';
import 'package:hulul/features/settings/presentation/widgets/settings/confirm_logout_dialog.dart';
import 'package:hulul/features/settings/presentation/widgets/settings/day_night_switch.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.read<GeneralCubit>().state.user;
    final generalCubit = context.read<GeneralCubit>();
    return BlocListener<GeneralCubit, GeneralState>(
      listener: (context, state) {
        if (state.isLoggedOut) {
          CustomToast.showSuccess(state.errorMessage!);
          generalCubit.deleteLoginToken();
          context.pushNamedAndRemoveAll(AppRoutes.login);
        }
        if (state.isFailure) {
          CustomToast.showFailure(state.errorMessage!);
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.white,
        appBar: CustomAppBar(
          title: AppStrings.instance.settings,
        ),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.w),
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: 24.h),
                CircleAvatar(
                  radius: 50.r,
                  backgroundImage:
                      generalCubit.state.user?.profilePhoto == null
                          ? AssetImage(AppImages.defaultProfilePicture)
                          : CachedNetworkImageProvider(
                            generalCubit.state.user!.profilePhoto!,
                          ),
                ),
                Text(
                  user?.name ?? "",
                  style: AppTextStyles.fontCairo24DarkBlueBold,
                ),

                SizedBox(height: 16.h),

                Divider(color: AppColors.lightGrey, thickness: 1),
                _buildSettingItem(
                  icon: AppIcons.personInfo,
                  backgroundColor: Color(0XFF407093).withAlpha(25),
                  title: AppStrings.instance.personalData,
                  onTap: () {
                    context.pushNamed(AppRoutes.personalInfo);
                  },
                ),
                Divider(color: AppColors.lightGrey, thickness: 1),
                _buildSettingItem(
                  icon: AppIcons.language,
                  backgroundColor: AppColors.lightPink,
                  title: AppStrings.instance.language,
                  value:
                      context.read<GeneralCubit>().state.currentLanguage ==
                              LanguageType.arabic
                          ? AppStrings.instance.arabic
                          : AppStrings.instance.english,
                  onTap: () {
                    showModalBottomSheet(
                      context: context,

                      builder: (_) => ChooseLanguageBottomSheet(),
                    );
                  },
                ),
                Divider(color: AppColors.lightGrey, thickness: 1),

                // _buildSettingItem(
                //   icon: AppIcons.fingerPrint,
                //   backgroundColor: AppColors.lightPurple,
                //   forgroundColor: Color(0xff8000FF),
                //   title: AppStrings.instance.fingerPrint,
                //   onTap: () {},
                // ),
                // Divider(color: AppColors.lightGrey, thickness: 1),

                // _buildThemeToggle(),
                // Divider(color: AppColors.lightGrey, thickness: 1),
                _buildSettingItem(
                  icon: AppIcons.password,
                  backgroundColor: AppColors.lightestBlue,
                  title: AppStrings.instance.password,
                  onTap: () {
                    context.pushNamed(AppRoutes.changePassword);
                  },
                ),
                Divider(color: AppColors.lightGrey, thickness: 1),
                _buildSettingItem(
                  icon: AppIcons.contract,
                  backgroundColor: Color(0xffFFDDCE),
                  title: AppStrings.instance.underTakings,
                  onTap: () {
                    context.pushNamed(AppRoutes.contracts);
                  },
                ),
                Divider(color: AppColors.lightGrey, thickness: 1),
                _buildSettingItem(
                  icon: AppIcons.wallet,
                  backgroundColor: AppColors.greenSuccess.withOpacity(0.2),
                  title: AppStrings.instance.payment,
                  onTap: () {
                    context.pushNamed(AppRoutes.payments);
                  },
                ),
                Divider(color: AppColors.lightGrey, thickness: 1),
                _buildSettingItem(
                  icon: AppIcons.danger,
                  backgroundColor: Colors.red.withOpacity(0.1),
                  title: AppStrings.instance.complaints,
                  onTap: () {
                    context.pushNamed(AppRoutes.complaintsList);
                  },
                ),
                Divider(color: AppColors.lightGrey, thickness: 1),

                // _buildSettingItem(
                //   icon: AppIcons.danger,
                //   backgroundColor: Color(0xffFFF4D3),
                //   title: AppStrings.instance.tasksOutOfInsurance,
                //   onTap: () {
                //     context.pushNamed(AppRoutes.outOfInsurance);
                //   },
                // ),
                // Divider(color: AppColors.lightGrey, thickness: 1),
                _buildSettingItem(
                  icon: AppIcons.trash,
                  backgroundColor: Color(0xffFEEEF1),
                  title: AppStrings.instance.deleteAccount,
                  onTap: () {
                    showDialog(
                      context: context,
                      barrierDismissible: true,
                      builder: (dialogContext) => ConfirmDeleteAccountDialog(),
                    );
                  },
                ),
                Divider(color: AppColors.lightGrey, thickness: 1),

                Padding(
                  padding: EdgeInsets.symmetric(vertical: 20.h),
                  child: ElevatedButton(
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder:
                            (context) => ConfirmLogoutDialog(
                              onConfirm: () {
                                generalCubit.logout(generalCubit.state.token!);
                              },
                            ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.symmetric(
                        vertical: 13.h,
                        horizontal: 16.w,
                      ),
                      backgroundColor: AppColors.gradientOrangeLight,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25.r),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          AppStrings.instance.logout,
                          style: AppTextStyles.fontCairo16WhiteRegular,
                        ),
                        SizedBox(width: 10.w),

                        SvgPicture.asset('assets/icons/logout.svg'),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSettingItem({
    required String icon,
    required String title,
    required Color backgroundColor,
    Color? forgroundColor,
    String? value,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 4.h),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(12.r),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: backgroundColor,
              ),
              child: SvgPicture.asset(
                icon,
                colorFilter:
                    forgroundColor != null
                        ? ColorFilter.mode(forgroundColor, BlendMode.srcIn)
                        : null,
              ),
            ),
            SizedBox(width: 12.w),
            Text(title, style: AppTextStyles.fontCairo16DeepBlueGreyRegular),
            Spacer(),
            if (value != null) ...[
              Text(value, style: AppTextStyles.fontCairo12TextGreyRegular),
              SizedBox(width: 16.w),
            ],
            CircleAvatar(
              backgroundColor: AppColors.lighterGrey,
              radius: 16.r,
              child: Icon(
                Icons.arrow_forward_ios,
                size: 16.r,
                color: AppColors.darkBlack,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildThemeToggle() {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4.h),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(12.r),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.lightGrey,
            ),
            child: SvgPicture.asset(AppIcons.mode),
          ),
          SizedBox(width: 12.w),
          Text(
            AppStrings.instance.darkMode,
            style: AppTextStyles.fontCairo16DeepBlueGreyRegular,
          ),
          Spacer(),
          DayNightSwitch(initialValue: true, onChanged: (value) {}),
        ],
      ),
    );
  }
}
