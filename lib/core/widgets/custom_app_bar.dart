import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hulul/core/constants/app_icons.dart';
import 'package:hulul/core/helper/navigator.dart';
import 'package:hulul/core/routes/app_routes.dart';
import 'package:hulul/core/theme/app_colors.dart';
import 'package:hulul/core/theme/app_text_styles.dart';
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
          return Text(
            state.selectedService?.name ?? "",
            style: AppTextStyles.fontCairo22BlackMedium,
          );
        },
      ),
      actionsPadding: EdgeInsets.symmetric(horizontal: 12.w),
      actions: [
        InkWell(
          onTap: () {
            context.pushNamed(AppRoutes.servicesDetails);
          },
          child: SvgPicture.asset(AppIcons.detailsIcon),
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
