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

class CustomAppBar {
  static serviceRequestAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.white,
      surfaceTintColor: AppColors.white,
      centerTitle: true,

      leading: GestureDetector(
        onTap: () {
          context.pop();
        },
        child: Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.lightGrey2,
          ),
          margin: EdgeInsets.all(5.r),
          child: Icon(Icons.arrow_back_ios_new, size: 20.r),
        ),
      ),
      title: BlocBuilder<RequestServiceCubit, RequestServiceState>(
        builder: (context, state) {
          return Text(state.selectedService?.name??"", style: AppTextStyles.fontCairo22BlackMedium);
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
}
