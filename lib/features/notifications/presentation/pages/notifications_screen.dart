import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul/core/config/global_cubit/general_cubit.dart';
import 'package:hulul/core/constants/app_strings.dart';
import 'package:hulul/core/theme/app_colors.dart';
import 'package:hulul/core/theme/app_text_styles.dart';
import 'package:hulul/features/notifications/data/models/notifications_response.dart';
import 'package:hulul/features/notifications/presentation/cubit/notifications_cubit.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:intl/intl.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hulul/core/constants/app_icons.dart';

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
                  ElevatedButton(
                    onPressed: () {
                      final generalCubit = context.read<GeneralCubit>();
                      context.read<NotificationsCubit>().getNotifications(
                        generalCubit.state.token!,
                        generalCubit.currentLocale.languageCode,
                      );
                    },
                    child: Text(AppStrings.instance.tryAgain),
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

  @override
  Widget build(BuildContext context) {
    final bool isRead = notification.readAt != null;

    return Container(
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
            ? Border.all(color: AppColors.orange.withOpacity(0.3), width: 1.2)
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
                  : AppColors.orange.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: SvgPicture.asset(
              AppIcons.notification,
              width: 18.w,
              height: 18.w,
              colorFilter: ColorFilter.mode(
                isRead ? AppColors.grey : AppColors.orange,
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
                        decoration: const BoxDecoration(
                          color: AppColors.orange,
                          shape: BoxShape.circle,
                        ),
                      ),
                  ],
                ),
                SizedBox(height: 5.h),
                Text(
                  notification.body,
                  style: AppTextStyles.fontCairo12SemiBlackMedium.copyWith(
                    fontWeight: FontWeight.normal,
                    color: AppColors.semiBlack.withOpacity(0.8),
                  ),
                ),
                SizedBox(height: 8.h),
                if (notification.createdAt != null)
                  Align(
                    alignment: AlignmentDirectional.centerEnd,
                    child: Text(
                      DateFormat.yMMMd().add_jm().format(notification.createdAt!),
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
          Container(width: 150.w, height: 14.h, color: Colors.white),
          SizedBox(height: 8.h),
          Container(width: double.infinity, height: 12.h, color: Colors.white),
          SizedBox(height: 4.h),
          Container(width: 200.w, height: 12.h, color: Colors.white),
        ],
      ),
    );
  }
}
