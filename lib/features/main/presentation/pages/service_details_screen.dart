import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul/core/constants/app_strings.dart';
import 'package:hulul/core/helper/navigator.dart';
import 'package:hulul/core/theme/app_colors.dart';
import 'package:hulul/core/theme/app_text_styles.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hulul/core/config/global_cubit/general_cubit.dart';
import 'package:hulul/features/main/data/models/services_response.dart';

class ServiceDetailsScreen extends StatelessWidget {
  final ServiceModel service;

  const ServiceDetailsScreen({super.key, required this.service});

  @override
  Widget build(BuildContext context) {
    final langCode = context.read<GeneralCubit>().currentLocale.languageCode;
    final isArabic = langCode == 'ar';

    final title = isArabic ? service.nameAr : service.nameEn;
    final description =
        isArabic ? service.descriptionAr : service.descriptionEn;

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        title: Text(
          AppStrings.instance.serviceDetails,
          style: AppTextStyles.fontCairo22BlackMedium,
        ),
        centerTitle: true,
        leading: GestureDetector(
          onTap: () {
            context.pop();
          },
          child: Container(
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.lightGrey2,
            ),
            margin: EdgeInsets.all(5.r),
            child: Icon(Icons.arrow_back_ios_new, size: 20.r),
          ),
        ),
        backgroundColor: AppColors.white,
        elevation: 0,
        foregroundColor: AppColors.black,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              sectionTitle(isArabic ? "عنوان الخدمة:" : "Service Title:"),
              sectionText(title!.isNotEmpty ? title : "---"),
              space(),

              if (description != null && description.isNotEmpty) ...[
                sectionTitle(
                  isArabic ? "نبذة عن الخدمة:" : "About the Service:",
                ),
                sectionText(description),
                space(),
              ],

              // We removed hardcoded features and occasions as the model does not contain them.
              // Kept booking instruction as it is generic for the app.
              sectionTitle(isArabic ? "كيف تحجز الخدمة؟" : "How to book?"),
              sectionText(
                isArabic
                    ? "اختر التاريخ والوقت المناسب لك عبر التطبيق، وسيصل فريقنا إليك في الموعد المحدد!"
                    : "Choose the appropriate date and time via the app, and our team will arrive on time!",
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget sectionTitle(String text) {
    return Text(text, style: AppTextStyles.fontCairo16BlackBold);
  }

  Widget sectionText(String text) {
    return Padding(
      padding: EdgeInsets.only(top: 4.h),
      child: Text(text, style: AppTextStyles.fontCairo14BlackRegular),
    );
  }

  Widget bulletList(List<String> items) {
    return Padding(
      padding: EdgeInsets.only(top: 4.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children:
            items
                .map(
                  (item) => Padding(
                    padding: EdgeInsets.only(bottom: 6.h),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text("• "),
                        Expanded(
                          child: Text(
                            item,
                            style: AppTextStyles.fontCairo14BlackRegular,
                          ),
                        ),
                      ],
                    ),
                  ),
                )
                .toList(),
      ),
    );
  }

  Widget space() => SizedBox(height: 20.h);
}
