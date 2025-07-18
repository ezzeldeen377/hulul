import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hulul/core/constants/app_icons.dart';
import 'package:hulul/core/constants/app_strings.dart';
import 'package:hulul/core/theme/app_colors.dart';
import 'package:hulul/core/theme/app_text_styles.dart';

class OutOfInsuranceDialog extends StatelessWidget {
  const OutOfInsuranceDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(backgroundColor: AppColors.white,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 13.w, vertical: 17.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgPicture.asset(AppIcons.shield),
            SizedBox(height: 13.h),
            Text(
              AppStrings.instance.youAreOutOfInsurance,
              style: AppTextStyles.fontCairo14DarkBlueBold,
            ),
            SizedBox(height: 13.h),
            Text(
              AppStrings.instance.insuranceAlertSubtitle,
              style: AppTextStyles.fontCairo10DarkBlackRegular,
            ),
            SizedBox(height: 13.h,),
            Row(
              children: [
                Checkbox(value: false, onChanged: (value){}),
                SizedBox(width: 10.w,),
                Text(AppStrings.instance.acceptConditions,style: AppTextStyles.fontCairo12BlackBold,)
              ],
            )
          ],
        ),
      ),
    );
  }
}
