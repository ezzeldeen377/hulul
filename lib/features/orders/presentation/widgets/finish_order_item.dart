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
import 'package:hulul/core/di/di.dart';
import 'package:hulul/core/helper/navigator.dart';
import 'package:hulul/core/routes/app_routes.dart';
import 'package:hulul/core/theme/app_colors.dart';
import 'package:hulul/core/theme/app_text_styles.dart';
import 'package:hulul/core/utils/custom_toast.dart';
import 'package:hulul/features/main/presentation/widgets/star_rating.dart';
import 'package:hulul/features/main/presentation/widgets/star_rating_show.dart';
import 'package:hulul/features/orders/data/models/task_item_model.dart';
import 'package:hulul/features/orders/data/models/tasks_response.dart';
import 'package:hulul/features/orders/presentation/cubits/orders/orders_cubit.dart';
import 'package:hulul/features/orders/presentation/cubits/orders/orders_state.dart';
import 'package:hulul/features/orders/presentation/widgets/rate_bottom_sheet.dart';
import 'package:intl/intl.dart';
import 'package:skeletonizer/skeletonizer.dart';

class FinishOrderItem extends StatefulWidget {
  final TaskItem taskItem;

  const FinishOrderItem({super.key, required this.taskItem});

  @override
  State<FinishOrderItem> createState() => _FinishOrderItemState();
}

class _FinishOrderItemState extends State<FinishOrderItem> {
  late TaskItem taskItem;

  @override
  void initState() {
    super.initState();
    taskItem = widget.taskItem;
  }

  void _updateTaskItem(TaskItem newItem) {
    setState(() {
      taskItem = newItem;
    });
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<GeneralCubit>();

    return GestureDetector(
      onTap:
          () => context.pushNamed(
            AppRoutes.orderDetails,
            arguments: {"data": taskItem, "isfinish": true},
          ),
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadiusDirectional.circular(20.r),
                  border: Border.all(color: AppColors.greenSuccess, width: .5),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      taskItem.type.name,
                      style: AppTextStyles.fontCairo14DarkBlueBold,
                    ),

                    SizedBox(height: 10.h),

                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Skeleton.ignore(
                                    child: SvgPicture.asset(
                                      AppIcons.person,
                                      width: 16.w,
                                      height: 16.h,
                                    ),
                                  ),
                                  SizedBox(width: 10.w),
                                  Text(
                                    "${AppStrings.instance.employee} :${taskItem.users.firstOrNull?.name ?? AppStrings.instance.noEmployee}",
                                    style:
                                        AppTextStyles.fontCairo10DarkBlueMedium,
                                  ),
                                ],
                              ),
                              SizedBox(height: 14.h),
                              Row(
                                children: [
                                  Skeleton.ignore(
                                    child: SvgPicture.asset(
                                      AppIcons.phoneColored,
                                      width: 16.w,
                                      height: 16.h,
                                    ),
                                  ),
                                  SizedBox(width: 10.w),
                                  Text(
                                    "${AppStrings.instance.phoneNumber} : ${taskItem.users.firstOrNull?.phone ?? AppStrings.instance.noEmployee} ",
                                    style:
                                        AppTextStyles.fontCairo10DarkBlueMedium,
                                  ),
                                  SizedBox(width: 5.w),
                                  if (taskItem.users.firstOrNull?.phone != null)
                                    GestureDetector(
                                      onTap: () {
                                        Clipboard.setData(
                                          ClipboardData(
                                            text:
                                                taskItem
                                                    .users
                                                    .firstOrNull
                                                    ?.phone ??
                                                "",
                                          ),
                                        );
                                        CustomToast.showSuccess(
                                          AppStrings.instance.numberCopied,
                                        );
                                      },
                                      child: const Icon(
                                        Icons.copy,
                                        color: AppColors.lightBlue,
                                      ),
                                    ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: 10.w),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              width: 110.w,
                              height: 25.h,
                              child: ListView.separated(
                                scrollDirection: Axis.horizontal,
                                itemCount: taskItem.attachmentsBefore.length,
                                separatorBuilder:
                                    (context, index) => SizedBox(width: 6.w),
                                itemBuilder:
                                    (context, index) => Container(
                                      width: 32.w,
                                      height: 24.h,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(
                                          4.r,
                                        ),
                                        image: DecorationImage(
                                          image:
                                              taskItem
                                                          .attachmentsBefore[index]
                                                          .fileUrl !=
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
                            InkWell(
                              onTap: () async {
                                if (taskItem.rating == 0) {
                                  final result = await showModalBottomSheet(
                                    backgroundColor: AppColors.white,
                                    context: context,
                                    builder:
                                        (context) => BlocProvider(
                                          create:
                                              (context) =>
                                                  getIt<OrdersCubit>()
                                                    ..selectTask(taskItem),
                                          child: const RateBottomSheet(),
                                        ),
                                  );

                                  if (result is TaskItem) {
                                    _updateTaskItem(result);
                                  }
                                }
                              },
                              child: StarRatingShow(
                                rating: taskItem.rating ?? 0,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          PositionedDirectional(
            top: 0,
            end: 0,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 25.w, vertical: 5.h),
              decoration: BoxDecoration(
                color: AppColors.greenSuccess,
                borderRadius: BorderRadiusDirectional.only(
                  topEnd: Radius.circular(20.r),
                  bottomStart: Radius.circular(20.r),
                ),
              ),
              child: Row(
                children: [
                  Skeleton.ignore(
                    child: SvgPicture.asset(
                      AppIcons.calendarColored,
                      width: 16.w,
                      height: 16.h,
                    ),
                  ),
                  SizedBox(width: 6.w),
                  Text(
                    DateFormat(
                      'EEEE d/M/y',
                      cubit.currentLocale.languageCode,
                    ).format(taskItem.startDate),
                    style: AppTextStyles.fontCairo10DarkBlueMedium.copyWith(
                      fontSize: 11.h,
                      color: AppColors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
