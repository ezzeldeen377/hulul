import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hulul/core/constants/app_icons.dart';
import 'package:hulul/core/constants/app_images.dart';
import 'package:hulul/core/constants/app_strings.dart';
import 'package:hulul/core/di/di.dart';
import 'package:hulul/core/helper/navigator.dart';
import 'package:hulul/core/theme/app_colors.dart';
import 'package:hulul/core/theme/app_text_styles.dart';
import 'package:hulul/core/widgets/view_full_image.dart';
import 'package:hulul/features/main/presentation/widgets/star_rating_show.dart';
import 'package:hulul/features/orders/data/models/tasks_response.dart';
import 'package:hulul/features/orders/presentation/widgets/order_details/resources_contract_item.dart';
import 'package:hulul/features/orders/presentation/widgets/order_details/task_info_sections.dart';
import 'package:hulul/features/settings/presentation/cubit/contracts/contracts_cubit.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:hulul/core/config/global_cubit/general_cubit.dart';
import 'package:hulul/features/settings/data/models/undertaking_response.dart';
import 'package:hulul/core/routes/app_routes.dart';

class OrderDetailsScreen extends StatefulWidget {
  const OrderDetailsScreen({
    super.key,
    required this.taskItem,
    this.isFinish = false,
  });

  final TaskItem taskItem;
  final bool? isFinish;

  @override
  State<OrderDetailsScreen> createState() => _OrderDetailsScreenState();
}

class _OrderDetailsScreenState extends State<OrderDetailsScreen> {
  int? _selectedUndertakingId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: AppColors.orange,
        child: Column(
          children: [
            SizedBox(height: 40.h),
            // Header
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => context.pop(),
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10.w,
                        vertical: 10.h,
                      ),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.white, width: 1),
                      ),
                      child: const Icon(
                        Icons.arrow_back_ios,
                        color: AppColors.white,
                      ),
                    ),
                  ),
                  SizedBox(width: 10.w),
                  Text(
                    AppStrings.instance.taskDetails,
                    style: AppTextStyles.fontCairo18WhiteSemiBold,
                  ),
                ],
              ),
            ),
            Expanded(
              child: Container(
                padding: EdgeInsets.only(right: 16.r, left: 16.r, top: 20.h),
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(50.r),
                    topRight: Radius.circular(50.r),
                  ),
                ),
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TaskHeaderSection(taskItem: widget.taskItem),
                      SizedBox(height: 16.h),
                      EmployeeInfoSection(taskItem: widget.taskItem),
                      BuildingInfoSection(building: widget.taskItem.building),
                      if (widget.taskItem.attachmentsBefore.isNotEmpty) ...[
                        Row(
                          children: [
                            SvgPicture.asset(AppIcons.imageIcon),
                            SizedBox(width: 10.w),
                            Text(
                              AppStrings.instance.imageBefore,
                              style: AppTextStyles.fontCairo14DarkBlueMedium,
                            ),
                          ],
                        ),
                        SizedBox(height: 14.h),
                        SizedBox(
                          height: 80.h,
                          child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                            itemCount: widget.taskItem.attachmentsBefore.length,
                            separatorBuilder:
                                (context, index) => SizedBox(width: 10.w),
                            itemBuilder:
                                (context, index) => Hero(
                                  tag: "image$index",
                                  child: GestureDetector(
                                    onTap: () {
                                      context.push(
                                        ViewFullImage(
                                          imageUrl:
                                              widget
                                                  .taskItem
                                                  .attachmentsBefore[index]
                                                  .fileUrl!,
                                          tag: "image$index",
                                        ),
                                      );
                                    },
                                    child: Container(
                                      width: 60.w,
                                      height: 75.h,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(
                                          10.r,
                                        ),
                                        image: DecorationImage(
                                          image:
                                              widget
                                                          .taskItem
                                                          .attachmentsBefore[index]
                                                          .fileUrl !=
                                                      null
                                                  ? CachedNetworkImageProvider(
                                                    widget
                                                        .taskItem
                                                        .attachmentsBefore[index]
                                                        .fileUrl!,
                                                  )
                                                  : const AssetImage(
                                                        AppImages.placeholder,
                                                      )
                                                      as ImageProvider,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                          ),
                        ),
                        SizedBox(height: 16.h),
                      ],
                      if (widget.isFinish! &&
                          widget.taskItem.attachmentsAfter.isNotEmpty) ...[
                        Row(
                          children: [
                            SvgPicture.asset(AppIcons.imageIcon),
                            SizedBox(width: 10.w),
                            Text(
                              AppStrings.instance.imageAfter,
                              style: AppTextStyles.fontCairo14DarkBlueMedium,
                            ),
                          ],
                        ),
                        SizedBox(height: 14.h),
                        SizedBox(
                          height: 80.h,
                          child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                            itemCount: widget.taskItem.attachmentsAfter.length,
                            separatorBuilder:
                                (context, index) => SizedBox(width: 10.w),
                            itemBuilder:
                                (context, index) => Hero(
                                  tag: "imageAfter$index",
                                  child: GestureDetector(
                                    onTap: () {
                                      context.push(
                                        ViewFullImage(
                                          imageUrl:
                                              widget
                                                  .taskItem
                                                  .attachmentsAfter[index]
                                                  .fileUrl!,
                                          tag: "imageAfter$index",
                                        ),
                                      );
                                    },
                                    child: Container(
                                      width: 60.w,
                                      height: 75.h,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(
                                          10.r,
                                        ),
                                        image: DecorationImage(
                                          image:
                                              widget
                                                          .taskItem
                                                          .attachmentsAfter[index]
                                                          .fileUrl !=
                                                      null
                                                  ? CachedNetworkImageProvider(
                                                    widget
                                                        .taskItem
                                                        .attachmentsAfter[index]
                                                        .fileUrl!,
                                                  )
                                                  : const AssetImage(
                                                        AppImages.placeholder,
                                                      )
                                                      as ImageProvider,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                          ),
                        ),
                        SizedBox(height: 16.h),
                      ],
                      const Divider(),
                      SizedBox(height: 10.h),
                      Text(
                        AppStrings.instance.underTakings,
                        style: AppTextStyles.fontCairo14DarkBlueMedium,
                      ),
                      SizedBox(height: 14.h),
                      widget.taskItem.undertakings.isEmpty
                          ? Center(
                            child: Text(
                              AppStrings.instance.noUnderTakingsTillNow,
                              style: AppTextStyles.fontCairo14DarkBlueMedium,
                            ),
                          )
                          : ListView.builder(
                            shrinkWrap: true,
                            padding: EdgeInsets.zero,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: widget.taskItem.undertakings.length,
                            itemBuilder: (context, index) {
                              final undertaking =
                                  widget.taskItem.undertakings[index];
                              return GestureDetector(
                                onTap: () {
                                  setState(() {
                                    if (_selectedUndertakingId ==
                                        undertaking.id) {
                                      _selectedUndertakingId = null;
                                    } else {
                                      _selectedUndertakingId = undertaking.id;
                                    }
                                  });
                                },
                                child: BlocProvider(
                                  create: (context) => getIt<ContractsCubit>(),
                                  child: ResourcesContractItem(
                                    contract: undertaking.toUndertakingModel(),
                                    isSelected:
                                        _selectedUndertakingId ==
                                        undertaking.id,
                                  ),
                                ),
                              );
                            },
                          ),
                      if (widget.taskItem.manualReports.isNotEmpty) ...[
                        const Divider(),
                        SizedBox(height: 10.h),
                        Text(
                          AppStrings.instance.manualReports,
                          style: AppTextStyles.fontCairo14DarkBlueMedium,
                        ),
                        SizedBox(height: 14.h),
                        ListView.builder(
                          shrinkWrap: true,
                          padding: EdgeInsets.zero,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: widget.taskItem.manualReports.length,
                          itemBuilder: (context, index) {
                            final report = widget.taskItem.manualReports[index];
                            return Card(
                              margin: EdgeInsets.symmetric(vertical: 6.h),
                              elevation: 2,
                              color: AppColors.white,
                              shadowColor: AppColors.grey.withOpacity(0.1),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12.r),
                              ),
                              child: ListTile(
                                leading: Icon(
                                  Icons.picture_as_pdf_rounded,
                                  color: AppColors.orange,
                                  size: 28.r,
                                ),
                                title: Text(
                                  report.title,
                                  style:
                                      AppTextStyles.fontCairo14DarkBlueMedium,
                                ),
                                trailing: const Icon(
                                  Icons.arrow_forward_ios_rounded,
                                  color: AppColors.grey,
                                  size: 16,
                                ),
                                onTap: () {
                                  Navigator.pushNamed(
                                    context,
                                    AppRoutes.pdfViewer,
                                    arguments: {
                                      'url': report.downloadUrl ??
                                          report.viewUrl ??
                                          "",
                                      'title': report.title,
                                    },
                                  );
                                },
                              ),
                            );
                          },
                        ),
                      ],
                      if (widget.isFinish!) ...[
                        SizedBox(height: 24.h),
                        Text(
                          AppStrings.instance.taskRating,
                          style: AppTextStyles.fontCairo14DarkBlueMedium,
                        ),
                        SizedBox(height: 14.h),
                        Center(
                          child: StarRatingShow(
                            rating: widget.taskItem.rating,
                            size: 36.r,
                          ),
                        ),
                      ],
                      SizedBox(height: 30.h),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
