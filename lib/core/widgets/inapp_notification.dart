import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hulul/core/constants/app_icons.dart';
import 'package:hulul/core/theme/app_colors.dart';
import 'package:hulul/core/theme/app_text_styles.dart';
import 'package:overlay_support/overlay_support.dart';

class InAppNotification {
  static void showTopNotification(BuildContext context,Widget content, {Duration? duration}) {
  showOverlayNotification(
    (context) => Padding(              // ❄️ <— shifts it down & inwards
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + 12, // status-bar + gap
        right: 16,
        left: 16,
      ),
      child: content,             // your custom widget (see below)
    ),
    duration: duration ?? Duration(seconds: 2),
    position: NotificationPosition.top,
  );
}


  
static Widget successStyle(String text) {
 return  Container(
        decoration: BoxDecoration(
          gradient: AppColors.greenSuccessGradient,          // mint background
          borderRadius: BorderRadius.circular(20), // rounded rectangle
        ),
        padding:  EdgeInsets.symmetric(horizontal: 16.w, vertical: 22.h),
        child: Row(
          children: [
            SvgPicture.asset(AppIcons.success,),
            SizedBox(width: 11.w),
            Expanded(
              child: Text(
                text,
                style: AppTextStyles.fontCairo16GreenBold,
              ),
            ),
          ],
        ),
      );
}

}