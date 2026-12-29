import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hulul/core/constants/app_icons.dart';
import 'package:hulul/core/constants/app_strings.dart';
import 'package:hulul/core/theme/app_colors.dart';
import 'package:hulul/core/theme/app_text_styles.dart';
import 'package:hulul/core/utils/custom_toast.dart';
import 'package:hulul/features/orders/data/models/tasks_response.dart';
import 'package:intl/intl.dart';

class TaskHeaderSection extends StatelessWidget {
  final TaskItem taskItem;
  const TaskHeaderSection({super.key, required this.taskItem});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                taskItem.type.name,
                style: AppTextStyles.fontCairo22DarkBlueBold,
              ),
            ),
            _StatusBadge(status: taskItem.status),
          ],
        ),
        SizedBox(height: 8.h),
        Row(
          children: [
            Icon(Icons.calendar_month, size: 16.r, color: AppColors.grey),
            SizedBox(width: 6.w),
            Text(
              DateFormat.yMMMMd(
                AppStrings.instance.languageCode,
              ).format(taskItem.startDate),
              style: AppTextStyles.fontCairo12TextGreyRegular,
            ),
            SizedBox(width: 16.w),
            Icon(Icons.access_time, size: 16.r, color: AppColors.grey),
            SizedBox(width: 6.w),
            Text(
              "${taskItem.startTime} - ${taskItem.endTime}",
              style: AppTextStyles.fontCairo12TextGreyRegular,
            ),
          ],
        ),
      ],
    );
  }
}

class _StatusBadge extends StatelessWidget {
  final TaskStatus status;
  const _StatusBadge({required this.status});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: status.color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: status.color.withOpacity(0.5)),
      ),
      child: Text(
        status.text,
        style: AppTextStyles.fontCairo12SemiBlackBold.copyWith(
          color: status.color,
        ),
      ),
    );
  }
}

class BuildingInfoSection extends StatelessWidget {
  final Building building;
  const BuildingInfoSection({super.key, required this.building});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 16.h),
      decoration: BoxDecoration(
        color: AppColors.lighterGrey,
        borderRadius: BorderRadius.circular(15.r),
        border: Border.all(color: AppColors.lightGrey.withOpacity(0.5)),
      ),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: AppColors.transparent),
        child: ExpansionTile(
          tilePadding: EdgeInsets.symmetric(horizontal: 16.w),
          leading: Icon(Icons.business, color: AppColors.orange, size: 20.r),
          title: Text(
            AppStrings.instance.buildingData,
            style: AppTextStyles.fontCairo16DarkBlackBold,
          ),
          childrenPadding: EdgeInsets.only(
            left: 16.w,
            right: 16.w,
            bottom: 16.h,
          ),
          children: [
            _BuildingDataRow(
              label: AppStrings.instance.buildingName,
              value: building.buildingName ?? "N/A",
            ),
            SizedBox(height: 12.h),
            _BuildingDataRow(
              label: AppStrings.instance.buildingType,
              value: building.buildingType,
            ),
            SizedBox(height: 12.h),
            _BuildingDataRow(
              label: AppStrings.instance.address,
              value: building.address,
            ),
            if (building.city != null || building.district != null) ...[
              SizedBox(height: 12.h),
              _BuildingDataRow(
                label: AppStrings.instance.cityDistrict,
                value:
                    "${building.city ?? ''} ${building.district != null ? '/ ${building.district}' : ''}",
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _BuildingDataRow extends StatelessWidget {
  final String label;
  final String value;
  const _BuildingDataRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 80.w,
          child: Text(
            label,
            style: AppTextStyles.fontCairo12TextGreyRegular,
          ),
        ),
        SizedBox(width: 8.w),
        Expanded(
          child: Text(
            value,
            style: AppTextStyles.fontCairo12SemiBlackBold,
          ),
        ),
      ],
    );
  }
}

class EmployeeInfoSection extends StatelessWidget {
  final TaskItem taskItem;
  const EmployeeInfoSection({super.key, required this.taskItem});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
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
            if (taskItem.users.firstOrNull?.phone != null)
              GestureDetector(
                onTap: () {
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
                child: const Icon(Icons.copy, color: AppColors.lightTeal),
              ),
          ],
        ),
      ],
    );
  }
}
