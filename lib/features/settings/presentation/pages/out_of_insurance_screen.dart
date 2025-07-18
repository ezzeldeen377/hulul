import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hulul/core/constants/app_icons.dart';
import 'package:hulul/core/constants/app_strings.dart';
import 'package:hulul/core/helper/navigator.dart';
import 'package:hulul/core/theme/app_colors.dart';
import 'package:hulul/core/theme/app_text_styles.dart';
import 'package:hulul/features/orders/data/models/tasks_response.dart';
import 'package:hulul/features/settings/presentation/widgets/out_of_Insurance/out_of_insurance_item.dart';
import 'package:hulul/features/settings/presentation/widgets/payments/payment_item.dart';

class OutOfInsuranceScreen extends StatelessWidget {
  const OutOfInsuranceScreen({super.key});

 @override
Widget build(BuildContext context) {
  return Scaffold(
    backgroundColor: AppColors.white,
    appBar: AppBar(
      backgroundColor: AppColors.white,
      title: Text(
        'خدمة خارج التامين',
        style: AppTextStyles.fontCairo22BlackMedium,
      ),
      centerTitle: true,
      leading: IconButton(
        onPressed: () => context.pop(),
        icon: const Icon(Icons.arrow_back_ios_new),
      ),
    ),
    body: Padding(
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      child: Column(
        children: [
          // Top Info Box
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: const Color(0xffFFF4D3),
              borderRadius: BorderRadius.circular(12.r),
            ),
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 16.h),
            child: Column(
              children: [
                SvgPicture.asset(AppIcons.danger, width: 60.w, height: 60.h),
                SizedBox(height: 10.h),
                Text(
                  "الخدمة خارج التامين",
                  style: AppTextStyles.fontCairo24DarkBlueBold,
                ),
                SizedBox(height: 10.h),
              ],
            ),
          ),
          SizedBox(height: 10.h),

          // 🔧 Wrap this in Expanded
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.circular(12.r),
              ),
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 16.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppStrings.instance.pendingOrders,
                    style: AppTextStyles.fontCairo18LightTealSemiBold,
                  ),
                  SizedBox(height: 16.h),

                  // No Expanded here
                  Expanded(
                    child: ListView.separated(
                      itemCount: 6,
                      separatorBuilder: (context, index) =>
                          SizedBox(height: 16.h),
                      itemBuilder: (context, index) {
                        return OutOfInsuranceItem(
                          taskItem: TaskItem.fake,
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

}
