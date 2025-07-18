import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul/core/common/models/home_alert_model.dart';

import 'package:hulul/core/theme/app_colors.dart';
import 'package:hulul/core/theme/app_text_styles.dart';
import 'package:hulul/features/main/presentation/widgets/home_alert.dart';

Widget buildTitle(String label, {bool isRequired = false}) {
  return RichText(
    text: TextSpan(
      text: label,
      style: AppTextStyles.fontCairo12TextGreyRegular,
      children: [
        if (isRequired)
          TextSpan(
            text: '*',
            style: AppTextStyles.fontCairo12TextGreyRegular.copyWith(
              color: AppColors.gradientOrangeDark,
            ),
          ),
      ],
    ),
  );
}
Widget buildRemovedAlert(HomeAlertModel alert, Animation<double> animation) {
  return SizeTransition(
    sizeFactor: animation,
    child: FadeTransition(
      opacity: animation,
      child: HomeAlert(
        alert: alert,
        isVisible: true,
        onClose: () {},
      ),
    ),
  );
}

Future<T?> showCustomBottomSheet<T>({
  required BuildContext context,
  required Widget child,
  double heightRatio = 0.8,
}) {
 return  showModalBottomSheet<T>(
    context: context,
    isScrollControlled: true,
    enableDrag: true,
    showDragHandle: true,
    constraints: BoxConstraints(
      maxHeight: MediaQuery.of(context).size.height * heightRatio,
    ),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(50.r),
        topRight: Radius.circular(50.r),
      ),
    ),
    backgroundColor: AppColors.white,
    builder: (_) => child,
  );
}