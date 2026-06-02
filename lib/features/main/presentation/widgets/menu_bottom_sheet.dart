import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul/core/theme/app_text_styles.dart';
import 'package:hulul/features/main/data/models/services_response.dart';
import 'package:hulul/features/main/presentation/widgets/menu_item.dart';

class MenuBottomSheet extends StatelessWidget {
  const MenuBottomSheet({
    super.key,
    required this.title,
    required this.services,
  });
  final String title;
  final List<ServiceModel> services;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 11.w, vertical: 5.h),
      child: Column(
        children: [
          Text(title, style: AppTextStyles.fontCairo18DarkBlueMedium),
          SizedBox(height: 10.h),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              childAspectRatio: 100.w / 120.h,
              crossAxisSpacing: 22.w,
              mainAxisSpacing: 18.h,
            ),
            itemCount: services.length,
            itemBuilder:
                (context, index) => MenuItem(
                  service: services[index],
                  index: index,
                  parentName: title,
                ),
          ),
        ],
      ),
    );
  }
}
