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
import 'package:hulul/features/main/data/models/master_response.dart';
import 'package:hulul/features/main/presentation/bloc/home/home_cubit.dart';
import 'package:hulul/features/main/presentation/widgets/feature_slider.dart';
import 'package:hulul/features/main/presentation/widgets/home_alert.dart';
import 'package:hulul/features/main/presentation/widgets/menu_bottom_sheet.dart';
import 'package:hulul/features/main/presentation/widgets/menu_item.dart';
import 'package:hulul/features/main/presentation/widgets/service_home_item.dart';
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
                                onClose: () => generalCubit.removeAlertAt(index),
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
                appBar: AppBar(
                  centerTitle: false,
                  actionsPadding: EdgeInsets.symmetric(horizontal: 12.w),
                  backgroundColor: AppColors.white,
                  surfaceTintColor: AppColors.white,
                  leading: InkWell(
                    onTap: () => context.pushNamed(AppRoutes.settings),
                    child: Container(
                      width: 40.w,
                      height: 40.w,
                      margin: EdgeInsets.all(2.r),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        image: DecorationImage(
                          image:
                              generalCubit.state.user?.profilePhoto == null
                                  ? AssetImage(AppImages.defaultProfilePicture)
                                  : CachedNetworkImageProvider(
                                    generalCubit.state.user!.profilePhoto!,
                                  ),
                          fit: BoxFit.fill,
                        ),
                        border: Border.all(
                          color: AppColors.primaryOrange,
                          width: 2.w,
                        ),
                      ),
                    ),
                  ),
                  title: BlocBuilder<GeneralCubit, GeneralState>(
                    builder: (context, state) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            AppStrings.instance.goodMorning,
                            style: AppTextStyles.fontCairo14GreyRegular,
                          ),
                          Text(
                            state.user?.name ?? '',
                            style: AppTextStyles.fontCairo14DarkBlackMedium,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      );
                    },
                  ),
                  actions: [
                    BlocBuilder<NotificationsCubit, NotificationsState>(
                      builder: (context, state) {
                        return InkWell(
                          onTap:
                              () => context.pushNamed(AppRoutes.notifications),
                          child: Badge.count(
                            alignment: AlignmentDirectional.topEnd,
                            textColor: AppColors.white,
                            isLabelVisible: state.unreadCount > 0,
                            count: state.unreadCount,
                            backgroundColor: AppColors.primaryOrange,
                            child: SvgPicture.asset(AppIcons.notification),
                          ),
                        );
                      },
                    ),
                  ],
                ),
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
                                  final cleanServices =
                                      state.masterData?.cleanServices ?? [];
                                  final maintainServices =
                                      state.masterData?.maintainServices ?? [];
                                  final otherServices =
                                      state.masterData?.otherServices ?? [];

                                  return Skeletonizer(
                                    enabled: state.isLoading,
                                    containersColor: Colors.grey[100],
                                    child: GridView.count(
                                      padding: EdgeInsets.zero,
                                      shrinkWrap: true,
                                      physics:
                                          const NeverScrollableScrollPhysics(),
                                      crossAxisCount: 3,
                                      mainAxisSpacing: 16.h,
                                      crossAxisSpacing: 12.w,
                                      childAspectRatio: 105.w / 100.h,
                                      children:
                                          state.isLoading
                                              ? List.generate(
                                                3,
                                                (index) => ServiceHomeItem(
                                                  index: index,
                                                  service: Service(
                                                    id: index,
                                                    name: 'Service Name',
                                                  ),
                                                ),
                                              )
                                              : [
                                                if (cleanServices.isNotEmpty)
                                                  ServiceHomeItem(
                                                    index: 0,
                                                    service: Service(
                                                      id: 7,
                                                      name:
                                                          AppStrings
                                                              .instance
                                                              .cleaningServices,
                                                    ),
                                                    sheetTitle:
                                                        AppStrings
                                                            .instance
                                                            .cleaningServices,
                                                    subServices: cleanServices,
                                                  ),
                                                if (maintainServices.isNotEmpty)
                                                  ServiceHomeItem(
                                                    index: 1,
                                                    service: Service(
                                                      id: 2,
                                                      name:
                                                          AppStrings
                                                              .instance
                                                              .maintenanceServices,
                                                    ), // id 2 plumbing/maint icon
                                                    sheetTitle:
                                                        AppStrings
                                                            .instance
                                                            .maintenanceServices, // Use appropriate string for Maint
                                                    subServices:
                                                        maintainServices,
                                                  ),
                                                if (otherServices.isNotEmpty)
                                                  ServiceHomeItem(
                                                    index: 2,
                                                    service: otherServices.first,
                                                  ),
                                              ],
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
                                          TextButton(
                                            onPressed: () {
                                              cubit.getCompleteOrders(
                                                generalCubit.state.token!,
                                                generalCubit
                                                    .currentLocale
                                                    .languageCode,
                                                SortType.dec.name,
                                              );
                                            },
                                            child: Text(
                                              AppStrings.instance.tryAgain,
                                            ),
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
                                    containersColor: Colors.grey[100],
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

  Widget _buildServiceItem(
    List<Service> services,
    Service service,
    String iconPath,
    Color color,
    int index,
  ) {
    return InkWell(
      onTap: () {
        if (index == 5) {
          showCustomBottomSheet(
            context: context,
            child: BlocProvider.value(
              value: context.read<HomeCubit>(),
              child: MenuBottomSheet(
                title: AppStrings.instance.more,
                services: services,
              ),
            ),
          );
        } else {
          context.pushNamed(
            AppRoutes.requestServices,
            arguments: {
              "services": services,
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
        width: 105.w,
        height: 100.h,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(12.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(iconPath, width: 42.w, height: 42.w),
            SizedBox(height: 14.h),
            Text(
              service.name,
              style: AppTextStyles.fontCairo14GreyMedium,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
