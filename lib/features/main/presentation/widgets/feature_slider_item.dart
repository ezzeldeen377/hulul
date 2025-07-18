import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul/core/constants/app_images.dart';
import 'package:hulul/core/constants/app_strings.dart';
import 'package:hulul/core/theme/app_colors.dart';
import 'package:hulul/core/theme/app_text_styles.dart';

class FeatureSliderItem extends StatelessWidget {
  const FeatureSliderItem({super.key, required this.image});
  final String image;
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          width: double.infinity,
          margin: EdgeInsets.symmetric(horizontal: 8.w),
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          decoration: BoxDecoration(
            image: DecorationImage(image: AssetImage(image), fit: BoxFit.fill),
            color: AppColors.gradientOrangeDark,
            borderRadius: BorderRadius.circular(14.r),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 32.h),
              Text('25% خصم', style: AppTextStyles.fontCairo22WhiteBlack),
              SizedBox(height: 8.h),
              Text(
                'اعرف اكثر عن عروضنا',
                style: AppTextStyles.fontCairo14WhiteRegular,
              ),

              SizedBox(height: 16.h),
            ],
          ),
        ),
        PositionedDirectional(
          bottom: 0,  
          end: 8.w,
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
            decoration: BoxDecoration(
              color: AppColors.gradientOrangeDark,
              borderRadius: BorderRadiusDirectional.only(
                topStart: Radius.circular(14.r),
                bottomEnd: Radius.circular(14.r),
              ),
            ),
            child: Text(
              AppStrings.instance.browse,
              style: TextStyle(color: Colors.white, fontSize: 14.sp),
            ),
          ),
        ),
      ],
    );
  }
}
