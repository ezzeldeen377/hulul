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
import 'package:hulul/core/config/global_cubit/general_cubit.dart';
import 'package:hulul/features/main/data/models/services_response.dart';
import 'package:hulul/features/main/presentation/bloc/home/home_cubit.dart';
import 'package:hulul/features/main/presentation/widgets/menu_bottom_sheet.dart';

class MenuItem extends StatelessWidget {
  const MenuItem({super.key, required this.index, required this.service});
  final ServiceModel service;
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
            "services": context.read<HomeCubit>().state.services,
            "service": service,
            "start": "08:00", // Need dynamic value
            "end": "18:00", // Need dynamic value
          },
        );
      },
      child: Container(
        clipBehavior: Clip.hardEdge,
        decoration: BoxDecoration(
          color: service.color,
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Column(
          children: [
            Expanded(
              child: SizedBox(
                width: double.infinity,
                child:
                    service.image != null && service.image!.isNotEmpty
                        ? (service.image!.endsWith('.svg')
                            ? SvgPicture.network(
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
                            )
                            : CachedNetworkImage(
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
                            ))
                        : Center(
                          child: SvgPicture.asset(
                            service.icon,
                            width: 30.w,
                            height: 30.h,
                          ),
                        ),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 6.h),
              child: Text(
                context.read<GeneralCubit>().currentLocale.languageCode == 'ar'
                    ? service.nameAr
                    : service.nameEn,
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
