import 'dart:convert';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hulul/core/constants/app_icons.dart';
import 'package:hulul/core/constants/app_images.dart';
import 'package:hulul/core/constants/app_strings.dart';
import 'package:hulul/core/helper/navigator.dart';
import 'package:hulul/core/theme/app_colors.dart';
import 'package:hulul/core/theme/app_text_styles.dart';
import 'package:hulul/core/utils/custom_toast.dart';
import 'package:hulul/core/widgets/view_full_image.dart';
import 'package:hulul/features/main/presentation/widgets/star_rating_show.dart';
import 'package:hulul/features/orders/data/models/contract_model.dart';
import 'package:hulul/features/orders/data/models/task_item_model.dart';
import 'package:hulul/features/orders/data/models/tasks_response.dart';
import 'package:hulul/features/orders/presentation/widgets/order_details/resources_contract_item.dart';
import 'package:hulul/features/settings/data/models/undertaking_response.dart';

class OrderDetailsScreen extends StatelessWidget {
  const OrderDetailsScreen({
    super.key,
    required this.taskItem,
    this.isFinish = false,
  });
  final TaskItem taskItem;
  final bool? isFinish;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: AppColors.orange,
        child: Column(
          children: [
            SizedBox(height: 40.h),
            // Header with percentage and edit button
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => context.pop(),
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10.w,
                        vertical: 10.h,
                      ),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.white, width: 1),
                      ),
                      child: Icon(Icons.arrow_back_ios, color: AppColors.white),
                    ),
                  ),
                  SizedBox(width: 10.w),
                  Text(
                    AppStrings.instance.taskDetails,
                    style: AppTextStyles.fontCairo18WhiteSemiBold,
                  ),
                ],
              ),
            ),
            Expanded(
              child: Container(
                padding: EdgeInsets.only(right: 16.r, left: 16.r, top: 20.h),
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(50.r),
                    topRight: Radius.circular(50.r),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      taskItem.type.name,
                      style: AppTextStyles.fontCairo22DarkBlueBold,
                    ),
                    SizedBox(height: 14.h),
                    Row(
                      children: [
                        SvgPicture.asset(AppIcons.person),
                        SizedBox(width: 10.w),
                        Text(
                          "${AppStrings.instance.employee} :${taskItem.users.firstOrNull?.name ?? AppStrings.instance.noEmployee}",
                          style: AppTextStyles.fontCairo14DarkBlueMedium,
                        ),
                      ],
                    ),
                    SizedBox(height: 14.h),
                    Row(
                      children: [
                        SvgPicture.asset(
                          AppIcons.phoneColored,
                          width: 16.w,
                          height: 16.h,
                        ),
                        SizedBox(width: 10.w),
                        Text(
                          "${AppStrings.instance.phoneNumber} : ${taskItem.users.firstOrNull?.phone ?? AppStrings.instance.noEmployee}",
                          style: AppTextStyles.fontCairo14DarkBlueMedium,
                        ),
                        SizedBox(width: 5.w),
                        GestureDetector(
                          onTap: () {
                            // Copy phone number to clipboard

                            if (taskItem.users.firstOrNull?.phone != null) {
                              Clipboard.setData(
                                ClipboardData(
                                  text: taskItem.users.firstOrNull!.phone!,
                                ),
                              );
                              CustomToast.showSuccess(
                                AppStrings.instance.numberCopied,
                              );
                            } else {
                              CustomToast.showFailure(
                                AppStrings.instance.noEmployee,
                              );
                            }
                          },
                          child: Icon(Icons.copy, color: Color(0xff3B6066)),
                        ),
                      ],
                    ),
                    SizedBox(height: 10.h),
                    if (taskItem.attachmentsBefore.isNotEmpty)
                      Column(
                        children: [
                          Row(
                            children: [
                              SvgPicture.asset(AppIcons.imageIcon),
                              SizedBox(width: 10.w),
                              Text(
                                AppStrings.instance.imageBefore,
                                style: AppTextStyles.fontCairo14DarkBlueMedium,
                              ),
                            ],
                          ),
                          SizedBox(height: 14.h),
                          SizedBox(
                            height: 80.h,
                            child: ListView.separated(
                              scrollDirection: Axis.horizontal,
                              itemCount: taskItem.attachmentsBefore.length,
                              separatorBuilder:
                                  (context, index) => SizedBox(width: 10.w),
                              itemBuilder:
                                  (context, index) => GestureDetector(
                                    onTap: () {
                                      context.push(
                                        ViewFullImage(
                                          imageUrl:
                                              taskItem
                                                  .attachmentsBefore[index]
                                                  .fileUrl!,
                                          tag: "image$index",
                                        ),
                                      );
                                    },
                                    child: Hero(
                                      tag: "image$index",
                                      child: Container(
                                        width: 60.w,
                                        height: 75.h,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            10.r,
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
                            ),
                          ),
                        ],
                      ),

                    if (isFinish! && taskItem.attachmentsAfter.isNotEmpty)
                      Column(
                        children: [
                          SizedBox(height: 10.h),

                          Row(
                            children: [
                              SvgPicture.asset(AppIcons.imageIcon),
                              SizedBox(width: 10.w),
                              Text(
                                AppStrings.instance.imageAfter,
                                style: AppTextStyles.fontCairo14DarkBlueMedium,
                              ),
                            ],
                          ),
                          SizedBox(height: 14.h),
                          SizedBox(
                            height: 80.h,
                            child: ListView.separated(
                              scrollDirection: Axis.horizontal,
                              itemCount: taskItem.attachmentsAfter.length,
                              separatorBuilder:
                                  (context, index) => SizedBox(width: 10.w),
                              itemBuilder:
                                  (context, index) => GestureDetector(
                                    onTap: () {
                                      context.push(
                                        ViewFullImage(
                                          imageUrl:
                                              taskItem
                                                  .attachmentsAfter[index]
                                                  .fileUrl!,
                                          tag: "imageAfter$index",
                                        ),
                                      );
                                    },
                                    child: Hero(
                                      tag: "imageAfter$index",
                                      child: Container(
                                        width: 60.w,
                                        height: 75.h,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            10.r,
                                          ),
                                          image: DecorationImage(
                                            image:
                                                taskItem
                                                            .attachmentsAfter[index]
                                                            .fileUrl !=
                                                        null
                                                    ? CachedNetworkImageProvider(
                                                      taskItem
                                                          .attachmentsAfter[index]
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
                            ),
                          ),
                        ],
                      ),
                    SizedBox(height: 10.h),
                    Divider(),
                    SizedBox(height: 10.h),

                    Text(
                      "التعهد",
                      style: AppTextStyles.fontCairo14DarkBlueMedium,
                    ),
                    SizedBox(height: 14.h),
                    taskItem.undertakings.isEmpty ||
                            taskItem.undertakings.first == null
                        ? Center(
                          child: Text(
                            AppStrings.instance.noUndertakingsAvailable,
                            style: AppTextStyles.fontCairo14DarkBlueMedium,
                          ),
                        )
                        : ListView.builder(
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          itemCount: taskItem.undertakings.length,
                          itemBuilder: (context, index) {
                            return ResourcesContractItem(
                              contract: taskItem.undertakings[index],
                              isSelected: false,
                            );
                          },
                        ),
                    SizedBox(height: 14.h),
                    if (isFinish!)
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            AppStrings.instance.taskRating,
                            style: AppTextStyles.fontCairo14DarkBlueMedium,
                          ),
                          SizedBox(height: 14.h),
                          Center(
                            child: StarRatingShow(
                              rating: taskItem.rating,
                              size: 36.r,
                            ),
                          ),
                        ],
                      ),
                    SizedBox(height: 14.h),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
