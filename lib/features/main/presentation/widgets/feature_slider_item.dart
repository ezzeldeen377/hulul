import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul/core/constants/app_strings.dart';
import 'package:hulul/core/theme/app_colors.dart';
import 'package:hulul/core/theme/app_text_styles.dart';
import 'package:hulul/features/main/data/models/home_response.dart';

class FeatureSliderItem extends StatelessWidget {
  const FeatureSliderItem({super.key, required this.slider});
  final SliderModel slider;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        CachedNetworkImage(
          imageUrl: slider.imageUrl,
          imageBuilder:
              (context, imageProvider) => Container(
                width: double.infinity,
                margin: EdgeInsets.symmetric(horizontal: 8.w),
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: imageProvider,
                    fit: BoxFit.fill,
                  ),
                  color: AppColors.gradientOrangeDark,
                  borderRadius: BorderRadius.circular(14.r),
                ),
              ),
          placeholder:
              (context, url) => Container(
                width: double.infinity,
                margin: EdgeInsets.symmetric(horizontal: 8.w),
                decoration: BoxDecoration(
                  color: AppColors.gradientOrangeDark.withOpacity(0.5),
                  borderRadius: BorderRadius.circular(14.r),
                ),
                child: const Center(
                  child: CircularProgressIndicator(color: AppColors.white),
                ),
              ),
          errorWidget:
              (context, url, error) => Container(
                width: double.infinity,
                margin: EdgeInsets.symmetric(horizontal: 8.w),
                decoration: BoxDecoration(
                  color: AppColors.gradientOrangeDark,
                  borderRadius: BorderRadius.circular(14.r),
                ),
                child: Center(
                  child: Text(
                    slider.title,
                    style: AppTextStyles.fontCairo22WhiteBlack,
                  ),
                ),
              ),
        ),
        Positioned.fill(
          child: Container(
            margin: EdgeInsets.symmetric(horizontal: 8.w),
            padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 20.h),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14.r),
              gradient: LinearGradient(
                colors: [
                  const Color.fromRGBO(0, 0, 0, 0),
                  AppColors.black.withValues(alpha: 0.6),
                ],
                stops: [0.4, 0.9],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  slider.title,
                  style: AppTextStyles.fontCairo22WhiteBlack,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                if (slider.subTitle.isNotEmpty)
                  Text(
                    slider.subTitle,
                    style: AppTextStyles.fontCairo14WhiteRegular,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
              ],
            ),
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
              style: TextStyle(color: AppColors.white, fontSize: 14.sp),
            ),
          ),
        ),
      ],
    );
  }
}
