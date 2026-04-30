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
import 'package:hulul/core/config/global_cubit/general_cubit.dart';
import 'package:hulul/features/main/data/models/services_response.dart';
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
  final ServiceModel service;
  final int index;
  final String? sheetTitle;
  final List<ServiceModel>? subServices;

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
                title: sheetTitle ?? service.nameAr,
                services: subServices!,
              ),
            ),
          );
        } else if (index == 5) {
          final state = context.read<HomeCubit>().state;
          final List<ServiceModel> allServices = state.services;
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
              "services": context.read<HomeCubit>().state.services,
              "service": service,
              "start": "08:00", // Needs dynamic value if workStartTime moved?
              "end": "18:00", // Needs dynamic value if workEndTime moved?
            },
          );
        }
      },
      child: Container(
        clipBehavior: Clip.hardEdge,
        decoration: BoxDecoration(
          color: index == 5 ? null : service.color,
          borderRadius: BorderRadius.circular(12.r),
          border: index == 5 ? Border.all(color: AppColors.greenSuccess) : null,
        ),
        child: Column(
          children: [
            Expanded(
              child: SizedBox(
                width: double.infinity,
                child:
                    service.image != null && service.image!.isNotEmpty
                        ? (service.image!.endsWith('.svg')
                            ? Skeleton.ignore(
                              child: SvgPicture.network(
                                service.image!,
                                fit: BoxFit.cover,
                                placeholderBuilder:
                                    (_) => Center(
                                      child: SvgPicture.asset(
                                        service.icon,
                                        width: 30.w,
                                        height: 30.h,
                                      ),
                                    ),
                              ),
                            )
                            : Skeleton.ignore(
                              child: CachedNetworkImage(
                                imageUrl: service.image!,
                                fit: BoxFit.cover,
                                errorWidget:
                                    (context, error, stackTrace) => Center(
                                      child: SvgPicture.asset(
                                        service.icon,
                                        width: 30.w,
                                        height: 30.h,
                                      ),
                                    ),
                              ),
                            ))
                        : Skeleton.ignore(
                          child: Center(
                            child: SvgPicture.asset(
                              service.icon,
                              width: 30.w,
                              height: 30.h,
                            ),
                          ),
                        ),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 6.h),
              child: Text(
                index == 5
                    ? AppStrings.instance.more
                    : (context
                                .read<GeneralCubit>()
                                .currentLocale
                                .languageCode ==
                            'ar'
                        ? service.nameAr
                        : service.nameEn),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.fontCairo12BlackMedium.copyWith(
                  height: 1.2,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
