import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hulul/core/constants/app_icons.dart';
import 'package:hulul/core/constants/app_images.dart';
import 'package:hulul/core/constants/app_strings.dart';
import 'package:hulul/core/theme/app_colors.dart';
import 'package:hulul/core/theme/app_text_styles.dart';

class OldOfferCard extends StatelessWidget {
  const OldOfferCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(32.r),
        color: AppColors.black,
      ),
      padding: EdgeInsets.symmetric(
        horizontal: 12.w,
        vertical: 5.h,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              Image.asset(
                AppImages.offerBackground,
                height: 332.h,
                fit: BoxFit.fill,
              ),
              Positioned(
                bottom: 0,
                child: Column(
                  children: [
                    Text(
                      AppStrings.instance.maintanceOffers,
                      style: AppTextStyles.fontCairo20WhiteBlack,
                    ),
                    SizedBox(height: 9.h),
                    Row(
                      children: [
                        Text(
                          "00.00",
                          style: AppTextStyles.fontCairo22WhiteMedium,
                        ),
                        SizedBox(width: 5.w),
                        SvgPicture.asset(
                          AppIcons.sar,
                          colorFilter: ColorFilter.mode(
                            AppColors.white,
                            BlendMode.srcIn,
                          ),
                        ),
                      ],
                    ),
                    Image.asset(AppImages.offerImage),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 15.h),
          Row(
            children: [
              SvgPicture.asset(AppIcons.star),
              SizedBox(width: 5.w),
              Text(
                AppStrings.instance.abourOffer,
                style: AppTextStyles.fontCairo16WhiteRegular,
              ),
            ],
          ),
          SizedBox(height: 15.h),
          Row(
            children: [
              SvgPicture.asset(AppIcons.star),
              SizedBox(width: 5.w),
              Text(
                AppStrings.instance.abourOffer,
                style: AppTextStyles.fontCairo16WhiteRegular,
              ),
            ],
          ),
          SizedBox(height: 15.h),
          Row(
            children: [
              SvgPicture.asset(AppIcons.star),
              SizedBox(width: 5.w),
              Text(
                AppStrings.instance.abourOffer,
                style: AppTextStyles.fontCairo16WhiteRegular,
              ),
            ],
          ),
          Spacer(),
          SizedBox(
            width: double.infinity,
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppColors.gradientOrangeLight,
                    AppColors.gradientOrangeDark,
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
                borderRadius: BorderRadius.circular(50.r),
              ),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                  padding: EdgeInsets.symmetric(vertical: 15.h),
                ),
                onPressed: () {},
                child: Text(
                  AppStrings.instance.showDetails,
                  style: AppTextStyles.fontCairo16WhiteSemiBold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
