import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul/core/constants/app_strings.dart';
import 'package:hulul/core/theme/app_text_styles.dart';
import 'package:hulul/core/theme/app_colors.dart';
import 'package:hulul/features/complaints/data/models/complaint_model.dart';

class ComplaintCard extends StatelessWidget {
  final Complaint complaint;
  final VoidCallback onTap;

  const ComplaintCard({
    super.key,
    required this.complaint,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(bottom: 16.h),
        padding: EdgeInsets.all(16.r),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(12.r),
          boxShadow: [
            BoxShadow(
              color: AppColors.subtleOverlay,
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  complaint.ticketNumber,
                  style: AppTextStyles.fontCairo14DarkBlueMedium,
                ),
                _StatusBadge(complaint: complaint),
              ],
            ),
            SizedBox(height: 8.h),
            Text(
              complaint.subjectAr,
              style: AppTextStyles.fontCairo16DarkBlackBold,
            ),
            SizedBox(height: 4.h),
            Text(
              complaint.descriptionAr,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.fontCairo12TextGreyRegular,
            ),
            SizedBox(height: 12.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  complaint.createdAt,
                  style: AppTextStyles.fontCairo12TextGreyRegular,
                ),
                Row(
                  children: [
                    Text(
                      "${AppStrings.instance.priority}: ",
                      style: AppTextStyles.fontCairo12TextGreyRegular,
                    ),
                    Text(
                      _getPriorityText(complaint.priority),
                      style: AppTextStyles.fontCairo12SemiBlackBold.copyWith(
                        color: _getPriorityColor(complaint.priority),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _getPriorityText(String priority) {
    switch (priority.toLowerCase()) {
      case 'low':
        return AppStrings.instance.low;
      case 'medium':
        return AppStrings.instance.medium;
      case 'high':
        return AppStrings.instance.high;
      case 'urgent':
        return AppStrings.instance.urgent;
      default:
        return priority;
    }
  }

  Color _getPriorityColor(String priority) {
    switch (priority.toLowerCase()) {
      case 'low':
        return AppColors.success;
      case 'medium':
        return AppColors.orange;
      case 'high':
        return AppColors.error;
      case 'urgent':
        return AppColors.error;
      default:
        return AppColors.grey;
    }
  }
}

class _StatusBadge extends StatelessWidget {
  final Complaint complaint;

  const _StatusBadge({required this.complaint});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: complaint.statusColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(4.r),
      ),
      child: Text(
        complaint.statusText,
        style: AppTextStyles.fontCairo12SemiBlackBold.copyWith(
          color: complaint.statusColor,
        ),
      ),
    );
  }
}
