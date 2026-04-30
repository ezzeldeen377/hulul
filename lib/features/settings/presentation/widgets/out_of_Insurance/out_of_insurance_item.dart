import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul/core/config/global_cubit/general_cubit.dart';
import 'package:hulul/core/constants/app_icons.dart';
import 'package:hulul/core/constants/app_images.dart';
import 'package:hulul/core/constants/app_strings.dart';
import 'package:hulul/core/helper/navigator.dart';
import 'package:hulul/core/routes/app_routes.dart';
import 'package:hulul/core/theme/app_colors.dart';
import 'package:hulul/core/theme/app_text_styles.dart';
import 'package:hulul/core/utils/custom_toast.dart';
import 'package:hulul/core/widgets/custom_button.dart';
import 'package:hulul/features/orders/data/models/task_item_model.dart';
import 'package:hulul/features/orders/data/models/tasks_response.dart';
import 'package:intl/intl.dart';

class OutOfInsuranceItem extends StatelessWidget {
  final TaskItem taskItem;
  const OutOfInsuranceItem({super.key, required this.taskItem});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<GeneralCubit>();
    return GestureDetector(
      onTap:
          () => context.pushNamed(AppRoutes.orderDetails, arguments: taskItem),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadiusDirectional.circular(20.r),
          border: Border.all(color: AppColors.yellow, width: .5),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(taskItem.title, style: AppTextStyles.fontCairo14DarkBlueBold),
            SizedBox(height: 10.h),
            SizedBox(
              height: 25.h,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: taskItem.attachmentsBefore.length,
                separatorBuilder: (context, index) => SizedBox(width: 10.w),
                itemBuilder:
                    (context, index) => Container(
                      width: 32.w,
                      height: 24.h,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4.r),
                        image: DecorationImage(
                          image:
                              taskItem.attachmentsBefore[index].base64Content !=
                                      null
                                  ? MemoryImage(
                                    base64Decode(
                                      taskItem
                                          .attachmentsBefore[index]
                                          .base64Content!,
                                    ),
                                  )
                                  : const AssetImage(
                                        AppImages.placeholder,
                                      )
                                      as ImageProvider,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
              ),
            ),
            SizedBox(height: 10.h),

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
            Divider(),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      elevation: 0,
                      backgroundColor: AppColors.white,
                      side: BorderSide(color: AppColors.orange2, width: 1),
                    ),
                    onPressed: () {},
                    child: Text(
                      AppStrings.instance.cancel,
                      style: AppTextStyles.fontCairo14GreyRegular.copyWith(
                        color: AppColors.orange2,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 24.w),
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      elevation: 0,
                      backgroundColor: AppColors.orange2,
                    ),
                    onPressed: () {},
                    child: Text(
                      AppStrings.instance.callCenter,
                      style: AppTextStyles.fontCairo12WhiteRegular,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
