import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dash/flutter_dash.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hulul/core/common/models/track_status.dart';
import 'package:hulul/core/config/global_cubit/general_cubit.dart';
import 'package:hulul/core/constants/app_icons.dart';
import 'package:hulul/core/constants/app_strings.dart';
import 'package:hulul/core/helper/navigator.dart';
import 'package:hulul/core/theme/app_colors.dart';
import 'package:hulul/core/theme/app_text_styles.dart';
import 'package:hulul/features/calender/presentation/cubit/tracking/tracking_cubit.dart';
import 'package:hulul/features/calender/presentation/widgets/track_status_item.dart';
import 'package:hulul/features/orders/data/models/tasks_response.dart';
import 'package:url_launcher/url_launcher.dart';

class TrackTaskScreen extends StatelessWidget {
  const TrackTaskScreen({super.key, required this.task});
  final TaskItem task;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        title: Text(
          AppStrings.instance.trackEmployee,
          style: AppTextStyles.fontCairo22BlackMedium,
        ),
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            context.pop();
          },
          icon: Icon(Icons.arrow_back_ios_new),
        ),
      ),
      body: BlocBuilder<TrackingCubit, TrackingState>(
        builder: (context, state) {
          if (state.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.isFailure) {
            return Center(
              child: Text(state.errorMessage ?? "An error occurred"),
            );
          }

          if (state.isSuccess && state.trackingResponse != null) {
            final trackingData = state.trackingResponse!.data;
            final technician = trackingData.technician;

            final List<TrackStatus> trackList =
                trackingData.timeline.map((step) {
                  String iconPath = AppIcons.requested;
                  switch (step.statusKey) {
                    case "pending":
                      iconPath = AppIcons.requested;
                      break;
                    case "on_the_way":
                      iconPath = AppIcons.coming;
                      break;
                    case "arrived":
                      iconPath = AppIcons.reached;
                      break;
                    case "completed":
                      iconPath = AppIcons.finihed;
                      break;
                    default:
                      iconPath = AppIcons.requested;
                  }

                  final title =
                      context.read<GeneralCubit>().currentLocale.languageCode ==
                              'ar'
                          ? step.labelAr
                          : step.labelEn;

                  return TrackStatus(
                    title,
                    iconPath,
                    timestamp: step.timestamp,
                  );
                }).toList();

            final int coloredItems =
                trackingData.timeline.where((step) => step.completed).length;

            return Padding(
              padding: EdgeInsets.all(12.r),
              child: Column(
                children: [
                  if (technician != null)
                    Card(
                      elevation: 5,
                      color: AppColors.white,
                      shadowColor: AppColors.grey.withOpacity(0.2),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20.r),
                      ),
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          vertical: 16.h,
                          horizontal: 16.w,
                        ),
                        child: Column(
                          children: [
                            Container(
                              padding: EdgeInsets.all(12.r),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20.r),
                                border: Border.all(
                                  color: AppColors.greenSuccess.withOpacity(
                                    0.3,
                                  ),
                                ),
                              ),
                              child: Row(
                                children: [
                                  CachedNetworkImage(
                                    imageUrl:
                                        technician.technicianProfilePictureUrl,
                                    imageBuilder:
                                        (context, imageProvider) => Container(
                                          width: 48.w,
                                          height: 48.h,
                                          decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            image: DecorationImage(
                                              image: imageProvider,
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                        ),
                                    placeholder:
                                        (context, url) => Container(
                                          width: 48.w,
                                          height: 48.h,
                                          decoration: const BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: AppColors.grey2,
                                          ),
                                        ),
                                    errorWidget:
                                        (context, url, error) => Container(
                                          width: 48.w,
                                          height: 48.h,
                                          decoration: const BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: AppColors.grey2,
                                          ),
                                          child: const Icon(
                                            Icons.person,
                                            color: AppColors.grey,
                                          ),
                                        ),
                                  ),
                                  SizedBox(width: 12.w),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          technician.technicianName,
                                          style:
                                              AppTextStyles
                                                  .fontCairo12BlackBold,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        Text(
                                          technician.technicianPhone,
                                          style:
                                              AppTextStyles
                                                  .fontCairo14GreyRegular,
                                        ),
                                      ],
                                    ),
                                  ),
                                  InkWell(
                                    onTap: () async {
                                      final url = Uri.parse(
                                        technician.whatsappUrl,
                                      );
                                      try {
                                        if (await canLaunchUrl(url)) {
                                          await launchUrl(
                                            url,
                                            mode:
                                                LaunchMode.externalApplication,
                                          );
                                        } else {
                                          // Fallback for some Android devices
                                          await launchUrl(
                                            url,
                                            mode:
                                                LaunchMode.externalApplication,
                                          );
                                        }
                                      } catch (e) {
                                        debugPrint(
                                          "Error launching WhatsApp: $e",
                                        );
                                      }
                                    },
                                    borderRadius: BorderRadius.circular(30.r),
                                    child: Container(
                                      width: 40.w,
                                      height: 40.h,
                                      padding: EdgeInsets.all(8.r),
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                          color: AppColors.grey2,
                                        ),
                                      ),
                                      child: SvgPicture.asset(
                                        AppIcons.whatsapp,
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 8.w),
                                  InkWell(
                                    onTap: () async {
                                      final url = Uri.parse(technician.callUrl);
                                      try {
                                        if (await canLaunchUrl(url)) {
                                          await launchUrl(url);
                                        } else {
                                          await launchUrl(url);
                                        }
                                      } catch (e) {
                                        debugPrint("Error launching Call: $e");
                                      }
                                    },
                                    borderRadius: BorderRadius.circular(30.r),
                                    child: Container(
                                      width: 40.w,
                                      height: 40.h,
                                      padding: EdgeInsets.all(8.r),
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                          color: AppColors.grey2,
                                        ),
                                      ),
                                      child: SvgPicture.asset(AppIcons.call),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            if (trackingData.estimatedArrivalMinutes !=
                                null) ...[
                              SizedBox(height: 16.h),
                              Row(
                                children: [
                                  SvgPicture.asset(
                                    AppIcons.clock,
                                    width: 20.w,
                                    height: 20.h,
                                  ),
                                  SizedBox(width: 10.w),
                                  Text(
                                    AppStrings.instance.arrivalTime,
                                    style:
                                        AppTextStyles.fontCairo14BlackRegular,
                                  ),
                                  const Spacer(),
                                  Text(
                                    "${AppStrings.instance.min} ${trackingData.estimatedArrivalMinutes}",
                                    style:
                                        AppTextStyles
                                            .fontCairo14DarkBlackMedium,
                                  ),
                                ],
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  SizedBox(height: 24.h),
                  Expanded(
                    child: ListView.separated(
                      padding: EdgeInsets.only(bottom: 20.h),
                      itemCount: trackList.length,
                      separatorBuilder:
                          (context, index) => Row(
                            children: [
                              SizedBox(width: 22.w),
                              Dash(
                                direction: Axis.vertical,
                                length: 40.h,
                                dashLength: 5,
                                dashGap: 5,
                                dashColor:
                                    index < coloredItems - 1
                                        ? AppColors.greenSuccess
                                        : AppColors.grey,
                              ),
                            ],
                          ),
                      itemBuilder:
                          (context, index) => Padding(
                            padding: EdgeInsets.symmetric(vertical: 4.h),
                            child: TrackStatusItem(
                              status: trackList[index],
                              isColored: index < coloredItems,
                            ),
                          ),
                    ),
                  ),
                ],
              ),
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}
