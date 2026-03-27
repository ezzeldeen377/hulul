import 'dart:convert';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul/core/config/global_cubit/general_cubit.dart';
import 'package:hulul/core/constants/app_icons.dart';
import 'package:hulul/core/constants/app_strings.dart';
import 'package:hulul/core/helper/navigator.dart';
import 'package:hulul/core/routes/app_routes.dart';
import 'package:hulul/core/theme/app_colors.dart';
import 'package:hulul/core/theme/app_text_styles.dart';
import 'package:hulul/core/utils/custom_toast.dart';
import 'package:hulul/features/orders/data/models/task_item_model.dart';
import 'package:hulul/features/orders/data/models/tasks_response.dart';
import 'package:intl/intl.dart';

class CalenderTaskItem extends StatelessWidget {
  final TaskItem taskItem;
  const CalenderTaskItem({super.key, required this.taskItem});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<GeneralCubit>();
    print(taskItem.startDate);
    print(taskItem.startTime);
    print(taskItem.endTime);
    return GestureDetector(
      onTap:
          () => context.pushNamed(AppRoutes.orderDetails, arguments: taskItem),
      child: Stack(
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadiusDirectional.circular(20.r),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    SvgPicture.asset(
                      AppIcons.calendarColored,
                      width: 16.w,
                      height: 16.h,
                    ),
                    SizedBox(width: 6.w),
                    Text(
                      DateFormat(
                        'EEEE d/M/y',
                        cubit.currentLocale.languageCode,
                      ).format(taskItem.startDate),
                      style: AppTextStyles.fontCairo10DarkBlueMedium.copyWith(
                        fontSize: 11.h,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10.h),

                Row(
                  children: [
                    Text(
                      taskItem.type.name,
                      style: AppTextStyles.fontCairo12SemiBlackBold,
                    ),

                    Spacer(),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 13.w,
                        vertical: 5.h,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE0E4E8),
                        borderRadius: BorderRadius.circular(20.r),
                      ),
                      child: Row(
                        children: [
                          SvgPicture.asset(
                            AppIcons.clockColored,
                            width: 14.w,
                            height: 14.h,
                          ),
                          SizedBox(width: 10.w),
                          Text(
                            "${DateFormat.jm(context.read<GeneralCubit>().currentLocale.languageCode).format(DateFormat('HH:mm:ss').tryParse(taskItem.startTime) ?? DateTime.now())} ${AppStrings.instance.to} ${DateFormat.jm(context.read<GeneralCubit>().currentLocale.languageCode).format(DateFormat('HH:mm:ss').tryParse(taskItem.endTime) ?? DateTime.now())}",
                            style: AppTextStyles.fontCairo10DarkBlueMedium,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16.h),
                if (taskItem.isWaiting ||
                    taskItem.isPending ||
                    taskItem.isInProgress ||
                    taskItem.isArrived ||
                    taskItem.isOnTheWay)
                  RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      text: AppStrings.instance.employeeComing,
                      style: AppTextStyles.fontCairo13DarkOrangeRegular,
                      children: [
                        TextSpan(
                          text: " ${AppStrings.instance.trackOrder}",
                          style: AppTextStyles.fontCairo13DarkOrangeRegular
                              .copyWith(
                                decoration: TextDecoration.underline,
                                decorationColor: AppColors.gradientOrangeDark,
                              ),
                          recognizer:
                              TapGestureRecognizer()
                                ..onTap = () {
                                  context.pushNamed(
                                    AppRoutes.trackTask,
                                    arguments: taskItem,
                                  );
                                },
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
          PositionedDirectional(
            top: 0,
            end: 0,
            child: Container(
              decoration: BoxDecoration(
                color: taskItem.status.color,
                borderRadius: BorderRadiusDirectional.only(
                  topEnd: Radius.circular(10.r),
                  bottomStart: Radius.circular(10.r),
                ),
              ),
              padding: EdgeInsets.symmetric(vertical: 4.h, horizontal: 10.w),
              child: Text(
                taskItem.status.text,

                style: AppTextStyles.fontCairo14WhiteRegular,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
