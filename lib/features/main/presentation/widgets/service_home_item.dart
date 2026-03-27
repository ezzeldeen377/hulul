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
import 'package:skeletonizer/skeletonizer.dart';

class ServiceHomeItem extends StatelessWidget {
  const ServiceHomeItem({
    super.key,
    required this.index,
    required this.service,
    this.sheetTitle,
    this.subServices,
  });
  final Service service;
  final int index;
  final String? sheetTitle;
  final List<Service>? subServices;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(16.r),
      onTap: () {
        if (subServices != null) {
          showCustomBottomSheet(
            context: context,
            child: BlocProvider.value(
              value: context.read<HomeCubit>(),
              child: MenuBottomSheet(
                title: sheetTitle ?? service.name,
                services: subServices!,
              ),
            ),
          );
        } else if (index == 5) {
          final state = context.read<HomeCubit>().state;
          final List<Service> allServices = [
            ...state.masterData?.cleanServices ?? [],
            ...state.masterData?.maintainServices ?? [],
            ...state.masterData?.otherServices ?? [],
          ];
          showCustomBottomSheet(
            context: context,
            child: BlocProvider.value(
              value: context.read<HomeCubit>(),
              child: MenuBottomSheet(
                title: AppStrings.instance.more,
                services: allServices,
              ),
            ),
          );
        } else {
          context.pushNamed(
            AppRoutes.requestServices,
            arguments: {
              "services": <Service>[
                ...context.read<HomeCubit>().state.masterData?.cleanServices ??
                    [],
                ...context
                        .read<HomeCubit>()
                        .state
                        .masterData
                        ?.maintainServices ??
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
        }
      },
      child: Container(
        decoration: BoxDecoration(
          color: index == 5 ? null : service.color,
          borderRadius: BorderRadius.circular(20.r),
          border: index == 5 ? Border.all(color: AppColors.greenSuccess) : null,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            service.image != null && service.image!.isNotEmpty
                ? (service.image!.endsWith('.svg')
                    ? Skeleton.ignore(
                      child: SvgPicture.network(
                        service.image!,
                        width: 55.w,
                        height: 55.h,
                        placeholderBuilder:
                            (_) => SvgPicture.asset(
                              service.icon,
                              width: 55.w,
                              height: 55.h,
                            ),
                      ),
                    )
                    : Skeleton.ignore(
                      child: CachedNetworkImage(
                        imageUrl: service.image!,
                        width: 55.w,
                        height: 55.h,
                        fit: BoxFit.contain,
                        errorWidget:
                            (context, error, stackTrace) => SvgPicture.asset(
                              service.icon,
                              width: 55.w,
                              height: 55.h,
                            ),
                      ),
                    ))
                : Skeleton.ignore(
                  child: SvgPicture.asset(
                    service.icon,
                    width: 55.w,
                    height: 55.h,
                  ),
                ),
            SizedBox(height: 10.h),
            Text(
              index == 5 ? AppStrings.instance.more : service.name,
              textAlign: TextAlign.center,
              style: AppTextStyles.fontCairo12BlackMedium,
            ),
          ],
        ),
      ),
    );
  }
}
