// New File: widgets/request_service/request_service_form.dart

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hulul/core/config/global_cubit/general_cubit.dart';
import 'package:hulul/core/constants/app_icons.dart';
import 'package:hulul/core/constants/app_strings.dart';
import 'package:hulul/core/helper/navigator.dart';
import 'package:hulul/core/helper/validators.dart';
import 'package:hulul/core/routes/app_routes.dart';
import 'package:hulul/core/theme/app_colors.dart';
import 'package:hulul/core/theme/app_text_styles.dart';
import 'package:hulul/core/utils/common_build_widgets.dart';
import 'package:hulul/core/utils/custom_toast.dart';
import 'package:hulul/core/widgets/custom_app_bar.dart';
import 'package:hulul/core/widgets/custom_dropdown_menu.dart';
import 'package:hulul/core/widgets/custom_rounded_button.dart';
import 'package:hulul/core/widgets/custom_text_field.dart';
import 'package:hulul/core/widgets/inapp_notification.dart';
import 'package:hulul/features/main/presentation/bloc/request_service/request_service_cubit.dart';
import 'package:hulul/features/main/presentation/bloc/request_service/request_service_state.dart';
import 'package:hulul/features/main/presentation/widgets/request_service/date_picker_section.dart';
import 'package:hulul/features/main/presentation/widgets/request_service/image_section.dart';
import 'package:hulul/features/main/presentation/widgets/request_service/location_selector_section.dart';
import 'package:hulul/features/main/presentation/widgets/request_service/time_slots_section.dart';

class RequestServiceScreen extends StatelessWidget {
  const RequestServiceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<RequestServiceCubit>();
    final generalCubit = context.read<GeneralCubit>();
    final buildings = generalCubit.state.user?.buildings ?? [];

    return BlocListener<RequestServiceCubit, RequestServiceState>(
      listener: (context, state) {
        if (state.isSuccess) {
          context.pop();
          InAppNotification.showTopNotification(
            context,
            InAppNotification.successStyle(
              AppStrings.instance.orderSendSuccessfully,
            ),
          );
        }
        if (state.isError) {
          CustomToast.showFailure(state.errorMessage ?? "");
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.white,
        appBar: CustomAppBar.serviceRequestAppBar(context),
        body: Container(
          clipBehavior: Clip.hardEdge,
          decoration: BoxDecoration(
            color: AppColors.background,

            borderRadius: BorderRadius.only(
              topRight: Radius.circular(50.r),
              topLeft: Radius.circular(50.r),
            ),
          ),
          margin: EdgeInsets.all(10.r),
          padding: EdgeInsets.symmetric(vertical: 24.h, horizontal: 17.w),
          child: Form(
            key: cubit.formKey,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  buildTitle(AppStrings.instance.type, isRequired: true),
                  SizedBox(height: 10.h),

                  BlocBuilder<RequestServiceCubit, RequestServiceState>(
                    builder: (context, state) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomDropdownMenu(
                            value: state.selectedService,
                            hint: AppStrings.instance.enterServiceType,
                            onChanged: (p0) {
                              cubit.updateServiceSelected(p0);
                            },
                            backgroundColor: AppColors.white,
                            items: state.services,
                            itemToString:
                                (p0) =>
                                    context
                                                .read<GeneralCubit>()
                                                .currentLocale
                                                .languageCode ==
                                            'ar'
                                        ? p0.nameAr
                                        : p0.nameEn!,
                            horizontalPadding: 24,
                          ),
                          if (state.selectedService != null &&
                              state.selectedService!.children.isNotEmpty) ...[
                            SizedBox(height: 10.h),
                            buildTitle(
                              AppStrings.instance.service,
                              isRequired: true,
                            ),
                            SizedBox(height: 10.h),
                            CustomDropdownMenu(
                              value: state.selectedSubService,
                              hint: AppStrings.instance.enterServiceType,
                              onChanged: (p0) {
                                cubit.updateSubServiceSelected(p0);
                              },
                              backgroundColor: AppColors.white,
                              items: state.selectedService!.children,
                              itemToString:
                                  (p0) =>
                                      context
                                                  .read<GeneralCubit>()
                                                  .currentLocale
                                                  .languageCode ==
                                              'ar'
                                          ? p0.nameAr
                                          : p0.nameEn!,
                              horizontalPadding: 24,
                            ),
                          ],
                        ],
                      );
                    },
                  ),
                  SizedBox(height: 10.h),

                  buildTitle(AppStrings.instance.orderDetails),
                  SizedBox(height: 10.h),

                  CustomTextField(
                    hintText: AppStrings.instance.enterOrderDetails,
                    validator: emptyValidator,
                    controller: cubit.descriptionController,
                    maxLines: 3,
                    verticalPadding: 12,
                    horizontalPadding: 10,
                  ),

                  SizedBox(height: 10.h),
                  buildTitle(AppStrings.instance.orderImages),
                  SizedBox(height: 10.h),
                  ImageSection(),
                  SizedBox(height: 10.h),
                  buildTitle(AppStrings.instance.orderDate),
                  SizedBox(height: 10.h),
                  DatePickerSection(),
                  SizedBox(height: 10.h),
                  buildTitle(AppStrings.instance.chooseInterval),
                  SizedBox(height: 10.h),
                  TimeSlotsSection(),
                  SizedBox(height: 10.h),
                  buildTitle(AppStrings.instance.location),
                  SizedBox(height: 10.h),
                  LocationSelectorSection(),
                  SizedBox(height: 10.h),
                ],
              ),
            ),
          ),
        ),
        bottomNavigationBar: BottomAppBar(
          color: AppColors.white,
          height: 60.h,
          padding: EdgeInsets.symmetric(horizontal: 17.w),
          child: BlocBuilder<RequestServiceCubit, RequestServiceState>(
            builder: (context, state) {
              return CustomRoundedButton(
                onTap:
                    state.isLoading
                        ? () {}
                        : () {
                              if (cubit.state.selectedImages == null ||
                                  cubit.state.selectedImages!.isEmpty) {
                                CustomToast.showFailure(
                                  AppStrings.instance.unlessOneImage,
                                );
                                return;
                              }

                              if (cubit.state.selectedTime == null) {
                                CustomToast.showFailure(
                                  AppStrings.instance.unlessOneInterval,
                                );
                                return;
                              }
                              if (cubit.state.selectedBuilding == null) {
                                CustomToast.showFailure(
                                  AppStrings.instance.selectLocation,
                                );
                                return;
                              }
                              if (cubit.state.selectedService != null &&
                                  cubit
                                      .state
                                      .selectedService!
                                      .children
                                      .isNotEmpty &&
                                  cubit.state.selectedSubService == null) {
                                CustomToast.showFailure(
                                  AppStrings.instance.enterServiceType,
                                );
                                return;
                              }
                              cubit.createRequestService(
                                generalCubit.state.token!,
                                generalCubit.currentLocale.languageCode,
                                generalCubit.state.user?.id ?? 0,
                              );
                            }
                            as VoidCallback,
                title: AppStrings.instance.save,
                isLoading: state.isLoading,
                backgroundColor: AppColors.gradientOrangeDark,
                textColor: AppColors.white,
              );
            },
          ),
        ),
      ),
    );
  }
}
