import 'dart:convert';
import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:hulul/core/common/screen/select_location_screen.dart';
import 'package:hulul/core/config/global_cubit/general_cubit.dart';
import 'package:hulul/core/constants/app_icons.dart';
import 'package:hulul/core/constants/app_images.dart';
import 'package:hulul/core/constants/app_strings.dart';
import 'package:hulul/core/helper/navigator.dart';
import 'package:hulul/core/helper/validators.dart';
import 'package:hulul/core/routes/app_routes.dart';
import 'package:hulul/core/theme/app_colors.dart';
import 'package:hulul/core/theme/app_text_styles.dart';
import 'package:hulul/core/utils/common_build_widgets.dart';
import 'package:hulul/core/widgets/custom_dropdown_menu.dart';
import 'package:hulul/core/widgets/custom_text_field.dart';
import 'package:hulul/core/widgets/view_full_image.dart';
import 'package:hulul/features/orders/data/models/tasks_response.dart';
import 'package:hulul/features/settings/presentation/cubit/peronal_info/personal_info_cubit.dart';
import 'package:hulul/features/settings/presentation/cubit/peronal_info/personal_info_state.dart';

class PersonalInfoScreen extends StatelessWidget {
  const PersonalInfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<PersonalInfoCubit>();
    final generalCubit = context.read<GeneralCubit>();
    final buildings = generalCubit.state.user?.buildings ?? [];

    return GestureDetector(
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),

      child: Scaffold(
        backgroundColor: AppColors.white,
        appBar: AppBar(
          backgroundColor: AppColors.white,
          surfaceTintColor: AppColors.white,
          title: Text(
            AppStrings.instance.personalData,
            style: AppTextStyles.fontCairo22BlackMedium,
          ),
          centerTitle: true,
          leading: IconButton(
            onPressed: () => context.pop(),
            icon: const Icon(Icons.arrow_back_ios_new),
          ),
        ),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: CircleAvatar(
                    radius: 50.r,
                    backgroundImage:
                        generalCubit.state.user?.profilePhoto == null
                            ? AssetImage(AppImages.defaultProfilePicture)
                            : CachedNetworkImageProvider(
                              generalCubit.state.user!.profilePhoto!,
                            ),
                  ),
                ),
                Center(
                  child: TextButton.icon(
                    onPressed: () {
                      context.pushNamed(AppRoutes.editPersonalInfo);
                    },
                    icon: SvgPicture.asset(AppIcons.pen),
                    label: Text(
                      AppStrings.instance.updatePersonalInfo,
                      style: AppTextStyles.fontCairo14DarkBlackMedium.copyWith(
                        color: AppColors.gradientOrangeDark,
                      ),
                    ),
                  ),
                ),
                buildTitle(AppStrings.instance.fullName),
                SizedBox(height: 10.h),

                CustomTextField(
                  controller: cubit.fullNameController,
                  filledColor: AppColors.background,
                  readOnly: true,
                  verticalPadding: 12,
                  horizontalPadding: 10,
                  isEnabled: false,
                ),
                SizedBox(height: 10.h),
                buildTitle(AppStrings.instance.nationalId),
                SizedBox(height: 10.h),
                CustomTextField(
                  controller: cubit.notionalIdController,
                  filledColor: AppColors.background,
                  readOnly: true,
                  verticalPadding: 12,
                  horizontalPadding: 10,
                  isEnabled: false,
                ),
                SizedBox(height: 10.h),
                buildTitle(AppStrings.instance.phoneNumber),
                SizedBox(height: 10.h),
                CustomTextField(
                  controller: cubit.phoneController,
                  filledColor: AppColors.background,
                  readOnly: true,
                  verticalPadding: 12,
                  horizontalPadding: 10,
                  isEnabled: false,
                ),
                SizedBox(height: 10.h),
                if (generalCubit.state.user?.phone2 != null)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      buildTitle(AppStrings.instance.otherPhoneNumber),
                      SizedBox(height: 10.h),
                      CustomTextField(
                        controller: cubit.otherPhoneController,
                        filledColor: AppColors.background,
                        verticalPadding: 12,
                        hintText: AppStrings.instance.optional,
                        horizontalPadding: 10,
                      ),
                      SizedBox(height: 10.h),
                    ],
                  ),
                buildTitle(AppStrings.instance.email),
                SizedBox(height: 10.h),
                CustomTextField(
                  controller: cubit.emailController,
                  filledColor: AppColors.background,
                  readOnly: true,
                  verticalPadding: 12,
                  horizontalPadding: 10,
                  isEnabled: false,
                ),
                SizedBox(height: 10.h),
                if (generalCubit.isSubUser)
                  buildTitle(AppStrings.instance.location),
                SizedBox(height: 10.h),
                if (generalCubit.isSubUser)
                  BlocBuilder<PersonalInfoCubit, PersonalInfoState>(
                    builder: (context, state) {
                      return Column(
                        children: [
                          CustomDropdownMenu<Building>(
                            items: buildings,
                            hint: AppStrings.instance.chooseOrderLocation,
                            itemToString: (p0) => p0.address,

                            value: state.selectedBuilding,
                            onChanged: (p0) {
                              cubit.changeSelectedBuilding(p0);
                            },
                            backgroundColor: AppColors.background,
                            horizontalPadding: 22.w,
                          ),
                          SizedBox(height: 10.h),
                          SizedBox(
                            height: 300.h,
                            child: SelectLocationScreen(
                              initialLatLng:
                                  state.selectedBuilding != null
                                      ? LatLng(
                                        state.selectedBuilding!.latitude,
                                        state.selectedBuilding!.longitude,
                                      )
                                      : LatLng(
                                        generalCubit
                                                .state
                                                .user
                                                ?.buildings
                                                ?.firstOrNull
                                                ?.latitude ??
                                            0,
                                        generalCubit
                                                .state
                                                .user
                                                ?.buildings
                                                ?.firstOrNull
                                                ?.longitude ??
                                            0,
                                      ),
                            ),
                          ),
                        ],
                      );
                    },
                  ),

                if (generalCubit.state.user?.contract.pdfDownloadUrl != null) ...[
                  SizedBox(height: 10.h),
                  buildTitle(
                    generalCubit.currentLocale.languageCode == 'ar'
                        ? "عقد العميل"
                        : "Client Contract",
                  ),
                  SizedBox(height: 10.h),
                  Card(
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
                        generalCubit.currentLocale.languageCode == 'ar'
                            ? "عرض العقد"
                            : "View Contract",
                        style: AppTextStyles.fontCairo14DarkBlueMedium,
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
                            'url': generalCubit.state.user!.contract.pdfDownloadUrl!,
                            'title': generalCubit.currentLocale.languageCode == 'ar'
                                ? "عرض العقد"
                                : "View Contract",
                          },
                        );
                      },
                    ),
                  ),
                ],

                SizedBox(height: 40.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
