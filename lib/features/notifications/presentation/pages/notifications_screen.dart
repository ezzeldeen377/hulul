import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul/core/config/global_cubit/general_cubit.dart';
import 'package:hulul/core/constants/app_strings.dart';
import 'package:hulul/core/theme/app_colors.dart';
import 'package:hulul/core/theme/app_text_styles.dart';
import 'package:hulul/core/widgets/custom_button.dart';
import 'package:hulul/features/notifications/data/models/notifications_response.dart';
import 'package:hulul/features/notifications/presentation/cubit/notifications_cubit.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:intl/intl.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hulul/core/constants/app_icons.dart';
import 'package:hulul/core/routes/app_routes.dart';
import 'package:hulul/features/orders/data/models/tasks_response.dart';
import 'package:hulul/features/auth/data/models/login_response.dart';
import 'package:hulul/features/main/data/models/master_response.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  @override
  void initState() {
    super.initState();
    final generalCubit = context.read<GeneralCubit>();
    context.read<NotificationsCubit>().getNotifications(
      generalCubit.state.token!,
      generalCubit.currentLocale.languageCode,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        surfaceTintColor: AppColors.white,
        title: Text(
          AppStrings.instance.notifications,
          style: AppTextStyles.fontNotoSans20DarkBlackBold,
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: AppColors.darkBlack),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: BlocBuilder<NotificationsCubit, NotificationsState>(
        builder: (context, state) {
          if (state.isLoading) {
            return Skeletonizer(
              enabled: true,
              child: ListView.builder(
                itemCount: 5,
                padding: EdgeInsets.all(16.w),
                itemBuilder: (context, index) => _NotificationTilePlaceholder(),
              ),
            );
          }

          if (state.isFailure) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(state.errorMessage ?? 'Error'),
                  SizedBox(height: 16.h),
                  CustomButton(
                    text: AppStrings.instance.tryAgain,
                    onPressed: () {
                      final generalCubit = context.read<GeneralCubit>();
                      context.read<NotificationsCubit>().getNotifications(
                        generalCubit.state.token!,
                        generalCubit.currentLocale.languageCode,
                      );
                    },
                    gradientColors: AppColors.primaryGradient,
                    width: 200.w,
                    height: 40.h,
                  ),
                ],
              ),
            );
          }

          if (state.isEmpty || state.notifications.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.notifications_off_outlined,
                    size: 64.r,
                    color: AppColors.grey,
                  ),
                  SizedBox(height: 16.h),
                  Text(
                    AppStrings.instance.noNotifications,
                    style: AppTextStyles.fontCairo16DarkBlackBold.copyWith(
                      color: AppColors.grey,
                    ),
                  ),
                ],
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: () async {
              final generalCubit = context.read<GeneralCubit>();
              await context.read<NotificationsCubit>().getNotifications(
                generalCubit.state.token!,
                generalCubit.currentLocale.languageCode,
              );
            },
            child: ListView.separated(
              itemCount: state.notifications.length,
              padding: EdgeInsets.all(16.w),
              separatorBuilder: (context, index) => SizedBox(height: 12.h),
              itemBuilder: (context, index) {
                final notification = state.notifications[index];
                return _NotificationTile(notification: notification);
              },
            ),
          );
        },
      ),
    );
  }
}

class _NotificationTile extends StatelessWidget {
  final NotificationItem notification;

  const _NotificationTile({required this.notification});

  Color _getNotificationColor(String? color) {
    switch (color) {
      case 'primary':
        return AppColors.orange;
      case 'warning':
        return AppColors.yellow;
      case 'success':
        return AppColors.greenSuccess;
      case 'danger':
        return AppColors.error;
      default:
        return AppColors.orange;
    }
  }

  String _getNotificationIcon(String? type) {
    if (type == null) return AppIcons.notification;
    if (type.contains('Complaint')) return AppIcons.detailsIcon;
    if (type.contains('TaskCompleted')) return AppIcons.success;
    if (type.contains('TaskDeleted')) return AppIcons.trash;
    if (type.contains('TaskCreated')) return AppIcons.requested;
    return AppIcons.notification;
  }

  @override
  Widget build(BuildContext context) {
    final bool isRead = notification.readAt != null;
    final Color themeColor = _getNotificationColor(notification.color);
    final String iconPath = _getNotificationIcon(notification.type);

    final bool isClickable =
        notification.dataType != NotificationDataType.unknown &&
        notification.dataId != null;

    return InkWell(
      onTap: isClickable
          ? () async {
              if (notification.dataType == NotificationDataType.complaint) {
                Navigator.of(context).pushNamed(
                  AppRoutes.complaintDetails,
                  arguments: notification.dataId,
                );
              } else if (notification.dataType == NotificationDataType.task) {
                showDialog(
                  context: context,
                  barrierDismissible: false,
                  builder: (context) => const Center(
                    child: CircularProgressIndicator(),
                  ),
                );
                try {
                  final generalCubit = context.read<GeneralCubit>();
                  final task = await context.read<NotificationsCubit>().getTaskDetails(
                    notification.dataId!,
                    generalCubit.state.token!,
                    generalCubit.currentLocale.languageCode,
                  );

                  if (context.mounted) {
                    Navigator.of(context).pop(); // Dismiss loading
                  }

                  if (task != null && context.mounted) {
                    Navigator.of(context).pushNamed(
                      AppRoutes.orderDetails,
                      arguments: task,
                    );
                  }
                } catch (e) {
                  if (context.mounted) {
                    Navigator.of(context).pop(); // Dismiss loading
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(e.toString().replaceAll('Exception: ', ''))),
                    );
                  }
                }
              }
            }
          : null,
      borderRadius: BorderRadius.circular(16.r),
      child: Container(
        padding: EdgeInsets.all(12.w),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: [
            BoxShadow(
              color: AppColors.grey.withOpacity(0.06),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
          border: !isRead
              ? Border.all(color: themeColor.withOpacity(0.3), width: 1.2)
              : Border.all(color: AppColors.lightGrey.withOpacity(0.4), width: 1),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Left Icon Circle
            Container(
              padding: EdgeInsets.all(10.w),
              decoration: BoxDecoration(
                color: isRead
                    ? AppColors.lighterGrey.withOpacity(0.8)
                    : themeColor.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: SvgPicture.asset(
                iconPath,
                width: 18.w,
                height: 18.w,
                colorFilter: ColorFilter.mode(
                  isRead ? AppColors.grey : themeColor,
                  BlendMode.srcIn,
                ),
              ),
            ),
            SizedBox(width: 12.w),
            // Content Right
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          notification.title,
                          style: isRead
                              ? AppTextStyles.fontCairo14DarkBlackMedium
                              : AppTextStyles.fontNotoSans14DarkBlackBold,
                        ),
                      ),
                      if (!isRead)
                        Container(
                          width: 7.w,
                          height: 7.w,
                          decoration: BoxDecoration(
                            color: themeColor,
                            shape: BoxShape.circle,
                          ),
                        ),
                    ],
                  ),
                  SizedBox(height: 5.h),
                  Text(
                    notification.message ?? notification.body,
                    style: AppTextStyles.fontCairo12SemiBlackMedium.copyWith(
                      fontWeight: FontWeight.normal,
                      color: AppColors.semiBlack.withOpacity(0.8),
                    ),
                  ),
                  SizedBox(height: 8.h),
                  if (notification.createdAtHuman != null ||
                      notification.createdAt != null)
                    Align(
                      alignment: AlignmentDirectional.centerEnd,
                      child: Text(
                        notification.createdAtHuman ??
                            DateFormat.yMMMd()
                                .add_jm()
                                .format(notification.createdAt!),
                        style: AppTextStyles.fontCairo10DarkBlueMedium.copyWith(
                          color: AppColors.grey,
                          fontSize: 9.sp,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NotificationTilePlaceholder extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.grey.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
  Container(width: 150.w, height: 14.h, color: AppColors.white),
  SizedBox(height: 8.h),
  Container(width: double.infinity, height: 12.h, color: AppColors.white),
  SizedBox(height: 4.h),
  Container(width: 200.w, height: 12.h, color: AppColors.white),
        ],
      ),
    );
  }
}
