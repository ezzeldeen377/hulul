import 'package:cached_network_image/cached_network_image.dart';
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
        context.pop();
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
          color: service.color,
          borderRadius: BorderRadius.circular(20.r),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            service.image != null && service.image!.isNotEmpty
                ? (service.image!.endsWith('.svg')
                    ? SvgPicture.network(
                      service.image!,
                      width: 55.w,
                      height: 55.h,
                      placeholderBuilder: (_) => SvgPicture.asset(service.icon),
                    )
                    : CachedNetworkImage(
                      imageUrl: service.image!,
                      width: 55.w,
                      height: 55.h,
                      fit: BoxFit.contain,
                      errorWidget:
                          (context, error, stackTrace) =>
                              SvgPicture.asset(service.icon),
                    ))
                : SvgPicture.asset(
                  service.icon,
                  width: 55.w,
                  height: 55.h,
                ),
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
