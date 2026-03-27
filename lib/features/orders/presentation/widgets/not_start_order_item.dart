import 'dart:convert';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul/core/config/global_cubit/general_cubit.dart';
import 'package:hulul/core/constants/app_icons.dart';
import 'package:hulul/core/constants/app_images.dart';
import 'package:hulul/core/constants/app_strings.dart';
import 'package:hulul/core/helper/extensions.dart';
import 'package:hulul/core/helper/navigator.dart';
import 'package:hulul/core/routes/app_routes.dart';
import 'package:hulul/core/theme/app_colors.dart';
import 'package:hulul/core/theme/app_text_styles.dart';
import 'package:hulul/core/utils/custom_toast.dart';
import 'package:hulul/features/orders/data/models/task_item_model.dart';
import 'package:hulul/features/orders/data/models/tasks_response.dart';
import 'package:intl/intl.dart';

class NotStartOrderItem extends StatelessWidget {
  final TaskItem taskItem;
  const NotStartOrderItem({super.key, required this.taskItem});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<GeneralCubit>();

    return GestureDetector(
      onTap:
          () => context.pushNamed(AppRoutes.orderDetails, arguments: taskItem),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadiusDirectional.circular(20.r),
              border: Border.all(color: AppColors.lightBlue, width: .5),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  taskItem.type.name,
                  style: AppTextStyles.fontCairo14DarkBlueBold,
                ),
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
                                  taskItem.attachmentsBefore[index].fileUrl !=
                                          null
                                      ? CachedNetworkImageProvider(
                                        taskItem
                                            .attachmentsBefore[index]
                                            .fileUrl!,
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
                      AppIcons.person,
                      width: 16.w,
                      height: 16.h,
                    ),
                    SizedBox(width: 10.w),
                    Text(
                      "${AppStrings.instance.employee} :${taskItem.users.firstOrNull?.name ?? context.l10n.notSetYet}",
                      style: AppTextStyles.fontCairo10DarkBlueMedium,
                    ),
                  ],
                ),
                SizedBox(height: 10.h),
                Row(
                  children: [
                    SvgPicture.asset(
                      AppIcons.phoneColored,
                      width: 16.w,
                      height: 16.h,
                    ),
                    SizedBox(width: 10.w),
                    Text(
                      "${AppStrings.instance.phoneNumber} : ${taskItem.users.firstOrNull?.phone ?? context.l10n.notSetYet} ",
                      style: AppTextStyles.fontCairo10DarkBlueMedium,
                    ),
                    SizedBox(width: 5.w),
                    if (taskItem.users.firstOrNull?.phone != null)
                      GestureDetector(
                        onTap: () {
                          // Copy phone number to clipboard
                          Clipboard.setData(
                            ClipboardData(
                              text: taskItem.users.firstOrNull?.phone ?? "",
                            ),
                          );
                          CustomToast.showSuccess(
                            AppStrings.instance.numberCopied,
                          );
                        },
                        child: Icon(Icons.copy, color: AppColors.lightBlue),
                      ),
                  ],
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
              ],
            ),
          ),
        ],
      ),
    );
  }
}
