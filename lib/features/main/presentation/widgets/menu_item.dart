import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hulul/core/constants/app_strings.dart';
import 'package:hulul/core/helper/navigator.dart';
import 'package:hulul/core/routes/app_routes.dart';
import 'package:hulul/core/theme/app_colors.dart';
import 'package:hulul/core/theme/app_text_styles.dart';
import 'package:hulul/core/utils/common_build_widgets.dart';
import 'package:hulul/features/main/data/models/master_response.dart';
import 'package:hulul/features/main/presentation/bloc/home/home_cubit.dart';
import 'package:hulul/features/main/presentation/widgets/menu_bottom_sheet.dart';

class MenuItem extends StatelessWidget {
  const MenuItem({super.key, required this.index, required this.service});
  final Service service;
  final int index;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(16.r),
      onTap: () {
        context.pushNamed(
          AppRoutes.requestServices,
          arguments: {
            "services": <Service>[
              ...context.read<HomeCubit>().state.masterData?.cleanServices ??
                  [],
              ...context.read<HomeCubit>().state.masterData?.maintainServices ??
                  [],
              ...context.read<HomeCubit>().state.masterData?.otherServices ??
                  [],
            ],
            "service": service,
            "start":
                context.read<HomeCubit>().state.masterData?.workStartTime ??
                "08:00",
            "end":
                context.read<HomeCubit>().state.masterData?.workEndTime ??
                "08:00",
          },
        );
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 0.w, vertical: 5.h),
        decoration: BoxDecoration(
          color: service.id == 13 ? null : service.color,
          borderRadius: BorderRadius.circular(20.r),
          border:
              service.id == 13
                  ? Border.all(color: AppColors.greenSuccess)
                  : null,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(service.icon),
            SizedBox(height: 10.h),
            Text(
              service.name,
              textAlign: TextAlign.center,
              style: AppTextStyles.fontCairo14DarkBlackMedium,
            ),
          ],
        ),
      ),
    );
  }
}
