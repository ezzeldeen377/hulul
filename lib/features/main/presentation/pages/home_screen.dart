import 'dart:convert';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hulul/core/config/global_cubit/general_cubit.dart';
import 'package:hulul/core/config/global_cubit/general_state.dart';
import 'package:hulul/core/constants/app_icons.dart';
import 'package:hulul/core/constants/app_images.dart';
import 'package:hulul/core/constants/app_strings.dart';
import 'package:hulul/core/helper/navigator.dart';
import 'package:hulul/core/routes/app_routes.dart';
import 'package:hulul/core/theme/app_colors.dart';
import 'package:hulul/core/theme/app_text_styles.dart';
import 'package:hulul/core/utils/common_build_widgets.dart';
import 'package:hulul/core/widgets/custom_button.dart';
import 'package:hulul/features/main/data/models/services_response.dart';
import 'package:hulul/features/main/presentation/bloc/home/home_cubit.dart';
import 'package:hulul/features/main/presentation/widgets/feature_slider.dart';
import 'package:hulul/features/main/presentation/widgets/home_alert.dart';
import 'package:hulul/features/main/presentation/widgets/menu_bottom_sheet.dart';
import 'package:hulul/features/main/presentation/widgets/menu_item.dart';
import 'package:hulul/features/main/presentation/widgets/service_home_item.dart';
import 'package:hulul/core/widgets/custom_app_bar.dart';
import 'package:hulul/features/orders/presentation/cubits/orders/orders_state.dart';
import 'package:hulul/features/orders/presentation/widgets/finish_order_item.dart';
import 'package:hulul/features/notifications/presentation/cubit/notifications_cubit.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:hulul/features/orders/data/models/tasks_response.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final GlobalKey<AnimatedListState> _listKey = GlobalKey<AnimatedListState>();
  final List<String> alerts = [
    AppStrings.instance.contractEndAlert,
    "Second Alert Message",
    "Third Alert Message",
    "Fourth Alert Message",
  ];

  Future<void> _onRefresh() async {
    final generalCubit = context.read<GeneralCubit>();
    final homeCubit = context.read<HomeCubit>();
    await homeCubit.getHomeData(
      generalCubit.state.token!,
      generalCubit.currentLocale.languageCode,
    );
    homeCubit.getServices(
      generalCubit.currentLocale.languageCode,
      token: generalCubit.state.token,
    );
    await generalCubit.getTasks(
      generalCubit.state.token!,
      generalCubit.currentLocale.languageCode,
      SortType.dec.name,
    );
    await generalCubit.getUser(
      generalCubit.state.token!,
      generalCubit.currentLocale.languageCode,
    );
    await context.read<NotificationsCubit>().getUnreadCount(
      generalCubit.state.token!,
      generalCubit.currentLocale.languageCode,
    );
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final generalCubit = context.read<GeneralCubit>();
      context.read<NotificationsCubit>().getUnreadCount(
        generalCubit.state.token!,
        generalCubit.currentLocale.languageCode,
      );
      context.read<HomeCubit>().getServices(
        generalCubit.currentLocale.languageCode,
        token: generalCubit.state.token,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final generalCubit = context.read<GeneralCubit>();
    final cubit = context.read<HomeCubit>();

    return ColoredBox(
      color: AppColors.white,
      child: SafeArea(
        child: Column(
          children: [
            BlocBuilder<GeneralCubit, GeneralState>(
              builder: (context, state) {
                print(
                  "&&&&&&&&&&&&&&&&&&&&&&&&&&&${state.visibleAlerts.length}",
                );

                return Stack(
                  alignment: AlignmentDirectional.bottomStart,
                  children: [
                    AnimatedList(
                      key: generalCubit.alertListKey,
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      initialItemCount: state.visibleAlerts.length,
                      itemBuilder: (context, index, animation) {
                        if (index >= state.visibleAlerts.length) {
                          return SizedBox.shrink();
                        }

                        final alert = state.visibleAlerts[index];
                        return SlideTransition(
                          position: Tween<Offset>(
                            begin: Offset(1, 0),
                            end: Offset.zero,
                          ).animate(animation),
                          child: FadeTransition(
                            opacity: animation,
                            child: Padding(
                              padding: EdgeInsets.only(bottom: 8.h),
                              child: HomeAlert(
                                alert: alert,
                                isVisible: true,
                                onClose:
                                    () => generalCubit.removeAlertAt(index),
                              ),
                            ),
                          ),
                        );
                      },
                    ),

                    if (state.remainingAlertsCount > 0)
                      Container(
                        margin: EdgeInsets.only(top: 4.h),
                        padding: EdgeInsets.symmetric(
                          horizontal: 12.w,
                          vertical: 6.h,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.primaryOrange,
                          borderRadius: BorderRadius.circular(16.r),
                        ),
                        child: Text(
                          '+${state.remainingAlertsCount}',
                          style: TextStyle(
                            color: AppColors.white,
                            fontSize: 12.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                  ],
                );
              },
            ),

            Expanded(
              child: Scaffold(
                backgroundColor: AppColors.white,
                appBar: CustomAppBar.homeAppBar(context),
                body: RefreshIndicator(
                  onRefresh: _onRefresh,
                  color: AppColors.gradientOrangeDark,
                  child: SingleChildScrollView(
                    physics: AlwaysScrollableScrollPhysics(),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        SizedBox(height: 14.h),
                        FeatureSlider(),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16.w),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              SizedBox(height: 14.h),
                              Text(
                                AppStrings.instance.requestService,
                                style: AppTextStyles.fontCairo16DarkBlackBold,
                              ),
                              SizedBox(height: 15.h),
                              BlocBuilder<HomeCubit, HomeState>(
                                builder: (context, state) {
                                  final services = state.services;

                                  return Skeletonizer(
                                    enabled: state.isLoading,
                                    containersColor: AppColors.lighterGrey,
                                    child: GridView.count(
                                      padding: EdgeInsets.zero,
                                      shrinkWrap: true,
                                      physics:
                                          const NeverScrollableScrollPhysics(),
                                      crossAxisCount: 2,
                                      mainAxisSpacing: 16.h,
                                      crossAxisSpacing: 12.w,
                                      childAspectRatio: 137.w / 120.h,
                                      children:
                                          state.isLoading
                                              ? List.generate(
                                                3,
                                                (index) => ServiceHomeItem(
                                                  index: index,
                                                  service: ServiceModel(
                                                    id: index,
                                                    nameAr: 'Service Name',
                                                    nameEn: 'Service Name',
                                                    isFeatured: false,
                                                    children: [],
                                                  ),
                                                ),
                                              )
                                              : services.map((service) {
                                                return ServiceHomeItem(
                                                  index: services.indexOf(
                                                    service,
                                                  ),
                                                  service: service,
                                                  sheetTitle:
                                                      generalCubit
                                                                  .currentLocale
                                                                  .languageCode ==
                                                              'ar'
                                                          ? service.nameAr
                                                          : service.nameEn ??
                                                              service.nameAr,
                                                  subServices: service.children,
                                                );
                                              }).toList(),
                                    ),
                                  );
                                },
                              ),
                              SizedBox(height: 16.h),
                              Text(
                                AppStrings.instance.completeTasks,
                                style: AppTextStyles.fontCairo16DarkBlackBold,
                              ),
                              SizedBox(height: 16.h),
                              BlocBuilder<HomeCubit, HomeState>(
                                buildWhen:
                                    (previous, current) =>
                                        previous.completeOrders !=
                                            current.completeOrders ||
                                        previous.isLoading != current.isLoading,
                                builder: (context, state) {
                                  if (state.isFailure) {
                                    return Center(
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Text(state.message),
                                          const SizedBox(height: 16),
                                          CustomButton(
                                            text: AppStrings.instance.tryAgain,
                                            onPressed: () {
                                              cubit.getCompleteOrders(
                                                generalCubit.state.token!,
                                                generalCubit
                                                    .currentLocale
                                                    .languageCode,
                                                SortType.dec.name,
                                              );
                                            },
                                            gradientColors: AppColors.primaryGradient,
                                            width: 200.w,
                                            height: 40.h,
                                          ),
                                        ],
                                      ),
                                    );
                                  }

                                  if (!state.isLoading &&
                                      state.completeOrders.isEmpty) {
                                    return Center(
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Icon(
                                            Icons.hourglass_empty,
                                            size: 64.r,
                                            color: AppColors.grey,
                                          ),
                                          SizedBox(height: 16.h),
                                          Text(
                                            AppStrings.instance.noTasksTillNow,
                                            style: TextStyle(
                                              fontSize: 18.sp,
                                              color: AppColors.grey,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ],
                                      ),
                                    );
                                  }

                                  final completeOrders =
                                      state.isLoading
                                          ? List.generate(
                                            3,
                                            (index) => TaskItem.fake,
                                          )
                                          : state.completeOrders;

                                  return Skeletonizer(
                                    enabled: state.isLoading,
                                    containersColor: AppColors.lighterGrey,
                                    child: ListView.separated(
                                      padding: EdgeInsets.symmetric(
                                        vertical: 10.h,
                                      ),
                                      shrinkWrap: true,
                                      separatorBuilder:
                                          (context, index) =>
                                              SizedBox(height: 16.h),
                                      physics: NeverScrollableScrollPhysics(),
                                      itemCount: completeOrders.length,
                                      itemBuilder: (context, index) {
                                        return FinishOrderItem(
                                          taskItem: completeOrders[index],
                                        );
                                      },
                                    ),
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 30.h),
                      ],
                    ),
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
