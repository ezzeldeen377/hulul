import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul/core/constants/app_strings.dart';
import 'package:hulul/core/theme/app_colors.dart';
import 'package:hulul/core/theme/app_text_styles.dart';

class CalenderCustomTabBar extends StatelessWidget {
  final TabController controller;

  const CalenderCustomTabBar({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return TabBar(
      controller: controller,
      indicatorSize: TabBarIndicatorSize.tab,
      unselectedLabelStyle: AppTextStyles.fontCairo16DeepBlueGreyRegular,
      labelStyle: AppTextStyles.fontCairo16DarkDeepOrangeSemiBold,
      labelColor: AppColors.gradientOrangeDark,
      dividerHeight: 0,
      indicator: BoxDecoration(
        color: AppColors.lighterGrey,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(25.r),
          topRight: Radius.circular(20.r),
        ),
      ),
      tabs: [
        Tab(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(AppStrings.instance.day),
          ),
        ),
        Tab(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(AppStrings.instance.week),
          ),
        ),
        Tab(child: FittedBox(fit: BoxFit.scaleDown, child: Text(AppStrings.instance.month))),
      ],
      unselectedLabelColor: AppColors.grey,
    );
  }
}
