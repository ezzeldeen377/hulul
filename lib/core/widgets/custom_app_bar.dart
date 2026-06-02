import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hulul/core/constants/app_icons.dart';
import 'package:hulul/core/helper/navigator.dart';
import 'package:hulul/core/routes/app_routes.dart';
import 'package:hulul/core/theme/app_colors.dart';
import 'package:hulul/core/theme/app_text_styles.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:hulul/core/constants/app_images.dart';
import 'package:hulul/core/constants/app_strings.dart';
import 'package:hulul/core/config/global_cubit/general_cubit.dart';
import 'package:hulul/core/config/global_cubit/general_state.dart';
import 'package:hulul/features/notifications/presentation/cubit/notifications_cubit.dart';
import 'package:hulul/features/main/presentation/bloc/request_service/request_service_cubit.dart';
import 'package:hulul/features/main/presentation/bloc/request_service/request_service_state.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final List<Widget>? actions;
  final bool showBackButton;
  final VoidCallback? onBackTap;
  final Color? backgroundColor;

  const CustomAppBar({
    super.key,
    this.title,
    this.actions,
    this.showBackButton = true,
    this.onBackTap,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: backgroundColor ?? AppColors.white,
      surfaceTintColor: AppColors.white,
      elevation: 0,
      centerTitle: true,
      leading:
          showBackButton
              ? GestureDetector(
                onTap: onBackTap ?? () => context.pop(),
                child: Container(
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.lightGrey2,
                  ),
                  margin: EdgeInsets.all(8.r),
                  child: Icon(Icons.arrow_back_ios_new, size: 18.r),
                ),
              )
              : null,
      title:
          title != null
              ? Text(title!, style: AppTextStyles.fontCairo18DarkBlueMedium)
              : null,
      actions: actions,
    );
  }

  static PreferredSizeWidget serviceRequestAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.white,
      surfaceTintColor: AppColors.white,
      centerTitle: true,
      leading: GestureDetector(
        onTap: () {
          context.pop();
        },
        child: Container(
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.lightGrey2,
          ),
          margin: EdgeInsets.all(5.r),
          child: Icon(Icons.arrow_back_ios_new, size: 20.r),
        ),
      ),
      title: BlocBuilder<RequestServiceCubit, RequestServiceState>(
        builder: (context, state) {
          return FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              state.selectedService?.nameAr ?? "",
              style: AppTextStyles.fontCairo22BlackMedium,
            ),
          );
        },
      ),
      actionsPadding: EdgeInsets.symmetric(horizontal: 12.w),
      actions: [
        BlocBuilder<RequestServiceCubit, RequestServiceState>(
          builder: (context, state) {
            return InkWell(
              onTap: () {
                if (state.selectedService != null) {
                  context.pushNamed(
                    AppRoutes.servicesDetails,
                    arguments: state.selectedService,
                  );
                }
              },
              child: SvgPicture.asset(AppIcons.detailsIcon),
            );
          },
        ),
      ],
    );
  }

  static PreferredSizeWidget homeAppBar(BuildContext context, {String? title}) {
    final generalCubit = context.read<GeneralCubit>();
    return AppBar(
      centerTitle: title != null,
      actionsPadding: EdgeInsets.symmetric(horizontal: 12.w),
      backgroundColor: AppColors.white,
      surfaceTintColor: AppColors.white,
      leading: InkWell(
        onTap: () => context.pushNamed(AppRoutes.settings),
        child: Container(
          width: 40.w,
          height: 40.w,
          margin: EdgeInsets.all(5.r),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            image: DecorationImage(
              image:
                  generalCubit.state.user?.profilePhoto == null
                      ? const AssetImage(AppImages.defaultProfilePicture)
                      : CachedNetworkImageProvider(
                            generalCubit.state.user!.profilePhoto!,
                          )
                          as ImageProvider,
              fit: BoxFit.fill,
            ),
            border: Border.all(
              color: AppColors.primaryOrange,
              width: 2.w,
            ),
          ),
        ),
      ),
      title:
          title != null
              ? Text(title, style: AppTextStyles.fontCairo22BlackMedium)
              : BlocBuilder<GeneralCubit, GeneralState>(
                builder: (context, state) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        AppStrings.instance.goodMorning,
                        style: AppTextStyles.fontCairo14GreyRegular,
                      ),
                      Text(
                        state.user?.name ?? '',
                        style: AppTextStyles.fontCairo14DarkBlackMedium,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  );
                },
              ),
      actions: [
        BlocBuilder<NotificationsCubit, NotificationsState>(
          builder: (context, state) {
            return InkWell(
              onTap: () => context.pushNamed(AppRoutes.notifications),
              child: Badge.count(
                alignment: AlignmentDirectional.topEnd,
                textColor: AppColors.white,
                isLabelVisible: state.unreadCount > 0,
                count: state.unreadCount,
                backgroundColor: AppColors.primaryOrange,
                child: SvgPicture.asset(
                  AppIcons.notification,
                  colorFilter: ColorFilter.mode(
                    AppColors.primaryOrange,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
