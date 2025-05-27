import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul/core/constants/app_images.dart';
import 'package:hulul/core/theme/app_colors.dart';
import 'package:hulul/core/theme/app_text_styles.dart';

class FeatureSliderItem extends StatelessWidget {
  const FeatureSliderItem({super.key});

  @override
  Widget build(BuildContext context) {
    return   Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(horizontal: 16.w,),
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(AppImages.featureBackground),
                      fit: BoxFit.fill,
                    ),
                    color: AppColors.gradientOrangeDark,
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 32.h),
                      Text(
                        'اعرف اكثر عن عروضنا',
                        style: AppTextStyles.fontCairo14WhiteRegular,
                      ),
                      SizedBox(height: 8.h),
                      Text(
                        '25% خصم',
                        style: AppTextStyles.fontCairo22WhiteMedium,
                      ),
                                            SizedBox(height: 8.h),

                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 40.w, vertical: 8.h),
                        decoration: BoxDecoration(
                          color: Color(0xffFF8A6D),
                          borderRadius: BorderRadius.circular(20.r),
                        ),
                        child: Text(
                          'عروضنا',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14.sp,
                          ),
                        ),
                      ),
                                            SizedBox(height: 16.h),

                    ],
                  ),
                );
  }
}