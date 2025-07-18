import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hulul/core/config/global_cubit/general_cubit.dart';
import 'package:hulul/core/config/global_cubit/general_state.dart';
import 'package:hulul/core/constants/app_icons.dart';
import 'package:hulul/core/constants/app_strings.dart';
import 'package:hulul/core/theme/app_colors.dart';
import 'package:hulul/core/theme/app_text_styles.dart';

class ChooseLanguageBottomSheet extends StatelessWidget {
  const ChooseLanguageBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GeneralCubit, GeneralState>(
      builder: (context, state) {
        return Container(
          padding: EdgeInsets.all(24.w),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppStrings.instance.selectLanguage,
                style: AppTextStyles.fontCairo18DarkBlueMedium,
              ),
              SizedBox(height: 24.h),

              /// --- Horizontal Language Row ---
              _buildLanguageBox(
                context: context,
                iconPath: 'assets/icons/en_icon.svg',
                text: AppStrings.instance.english,
                isSelected: state.currentLanguage == LanguageType.english,
                onTap: () {
                  context.read<GeneralCubit>().changeLanguage(
                    LanguageType.english,
                  );
                  Navigator.pop(context);
                },
              ),
              SizedBox(height: 20.h),
              _buildLanguageBox(
                context: context,
                iconPath: 'assets/icons/ar.svg',
                text: AppStrings.instance.arabic,
                isSelected: state.currentLanguage == LanguageType.arabic,
                onTap: () {
                  context.read<GeneralCubit>().changeLanguage(
                    LanguageType.arabic,
                  );
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildLanguageBox({
    required BuildContext context,
    required String iconPath,
    required String text,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(16.r),
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 14.h, horizontal: 12.w),
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.grey2, width: 1.5),
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Row(
          children: [
            SvgPicture.asset(iconPath, width: 24.w, height: 24.h),
            SizedBox(width: 12.w),
            Text(text, style: AppTextStyles.fontCairo14DarkBlackMedium),
            Spacer(),
              SizedBox(width: 8.w),
              Container(
                   width: 20.w,
                  height: 20.h,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color:isSelected? AppColors.gradientOrangeDark:AppColors.grey),
                ),
                padding: EdgeInsets.all(2.r),
                child:isSelected? Container(
               
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color:isSelected? AppColors.gradientOrangeDark:AppColors.grey,
                  ),
                ):null,
              ),
            
          ],
        ),
      ),
    );
  }
}
