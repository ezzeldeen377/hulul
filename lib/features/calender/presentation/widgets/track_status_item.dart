import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hulul/core/common/models/track_status.dart';
import 'package:hulul/core/constants/app_icons.dart';
import 'package:hulul/core/theme/app_colors.dart';
import 'package:hulul/core/theme/app_text_styles.dart';

class TrackStatusItem extends StatelessWidget {
  const TrackStatusItem({
    super.key,
    required this.status,
    required this.isColored,
  });
  final TrackStatus status;
  final bool isColored;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 44.w,
          height: 44.h,
          padding: EdgeInsets.all(11.r),
          decoration: BoxDecoration(
            color: AppColors.lightGrey2,
            shape: BoxShape.circle,
          ),
          child: SvgPicture.asset(
            status.iconPath,

            colorFilter:
                isColored
                    ? ColorFilter.mode(AppColors.greenSuccess, BlendMode.srcIn)
                    : null,
          ),
        ),
        SizedBox(width: 12.w),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(status.title, style: AppTextStyles.fontCairo16DarkBlackMedium),
            if (status.timestamp != null)
              Text(
                status.timestamp!,
                style: AppTextStyles.fontCairo14GreyRegular,
              ),
          ],
        ),
      ],
    );
  }
}
