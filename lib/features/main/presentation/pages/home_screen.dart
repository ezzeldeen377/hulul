import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hulul/core/constants/app_icons.dart';
import 'package:hulul/core/constants/app_images.dart';
import 'package:hulul/core/theme/app_colors.dart';
import 'package:hulul/core/theme/app_text_styles.dart';
import 'package:hulul/core/widgets/custom_text_field.dart';
import 'package:hulul/features/main/presentation/widgets/feature_slider.dart';
import 'package:hulul/features/main/presentation/widgets/feature_slider_item.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: Builder(
          builder: (context) {
            return GestureDetector(
              onTap: () {
                Scaffold.of(context).openDrawer();
              },
              child: Container(
                margin: EdgeInsets.all(4.w),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  image: DecorationImage(
                    image: NetworkImage(
                      "https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8dXNlciUyMHByb2ZpbGV8ZW58MHx8MHx8fDA%3D",
                    ),
                    fit: BoxFit.cover,
                  ),
                  border: Border.all(
                    color: AppColors.primaryOrange,
                    width: 2.w,
                  ),
                ),
              ),
            );
          },
        ),
        actionsPadding: EdgeInsets.symmetric(horizontal: 13.w),
        automaticallyImplyLeading: false,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("👋  صباح الخير", style: AppTextStyles.fontCairo14GreyRegular),
            Text(" محمد ", style: AppTextStyles.fontCairo14DarkBlackMedium),
          ],
        ),
        actions: [
          Badge.count(
            alignment: AlignmentDirectional.topEnd,
            textColor: AppColors.deepBlack,
            count: 1,
            backgroundColor: AppColors.asscentOrange,
            child: SvgPicture.asset(AppIcons.notification),
          ),
        ],
        surfaceTintColor: AppColors.white,
      ),
      drawer: Drawer(backgroundColor: AppColors.white),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: 5.h),
              // Location and Profile Row

              // Search Bar
              CustomTextField(
                height: 48.h,
                borderRadius: 14.r,
                prefixIcon: Padding(
                  padding: EdgeInsets.all(13.r),
                  child: SvgPicture.asset(AppIcons.search),
                ),
                hintText: 'ابحث عن خدمة',
                suffixIcon: Padding(
                  padding: EdgeInsets.all(4.r),
                  child: SvgPicture.asset(AppIcons.filter),
                ),
              ),
              SizedBox(height: 14.h),
              // Discount Banner
              FeatureSlider(),
              SizedBox(height: 14.h),
              // Services Section
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'خدماتنا',
                    style: AppTextStyles.fontCairo16DarkBlackMedium,
                  ),
                  Text(
                    'جميع الخدمات',
                    style: AppTextStyles.fontCairo12DarkOrangeRegular,
                  ),
                ],
              ),
              SizedBox(height: 8.h),

              // Services Grid
           Column(
             children: [
               Row(
                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
                 children: [
                   _buildServiceItem('نظافة', AppIcons.clean, AppColors.cleanColor),
                   _buildServiceItem('دهانات', AppIcons.paint, AppColors.paintColor),
                   _buildServiceItem('اصلاحات', AppIcons.repair, AppColors.repairColor),
                   _buildServiceItem('غسيل', AppIcons.wash, AppColors.cleanColor),
                 ],
               ),
               SizedBox(height: 16.h),
               Row(
                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
                 children: [
                   _buildServiceItem('سباكة', AppIcons.plumbing, AppColors.plumbingColor),
                   _buildServiceItem('تنفلات', AppIcons.transport, AppColors.transparentColor),
                   _buildServiceItem('اصلاحات', AppIcons.vacuum, AppColors.vacuumColor),
                   _buildServiceItem('المزيد', AppIcons.more, AppColors.moreColor),
                 ],
               ),
             ],
           ),

              // Featured Section
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'تم التسليم',
                    style: AppTextStyles.fontCairo16DarkBlackMedium,
                  ),
                  Text(
                    'المزيد',
                    style: AppTextStyles.fontCairo12DarkOrangeRegular,
                  ),
                ],
              ),
              SizedBox(height: 16.h),
              ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: 2,
                itemBuilder: (context, index) {
                  return _buildFeaturedItem();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

 Widget _buildServiceItem(String title, String iconPath, Color color) {
  return SizedBox(
    width: 75.w,
    height: 114.h, // Set your fixed height here
    child: Container(
      decoration: BoxDecoration(
        color: Colors.white,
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
          Container(
            padding: EdgeInsets.all(9.w),
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: SvgPicture.asset(
              iconPath,
              width: 28.w,
              height: 28.w,
            ),
          ),
          SizedBox(height: 14.h),
          Text(
            title,
            style: AppTextStyles.fontCairo12GreyMedium,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    ),
  );
}


  Widget _buildFeaturedItem() {
    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
      decoration: BoxDecoration(
        color: AppColors.navBackground,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 80.w,
            height: 80.w,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8.r),
              image: DecorationImage(
                image: AssetImage(AppImages.serviceImage),
                fit: BoxFit.cover,
              ),
            ),
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'نظافة المنزل',
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'خصم 20%',
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: AppColors.primaryOrange,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 4.h),
                Text(
                  '50 ريال/الساعة',
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: AppColors.deepGrey,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Row(
                  children: [
                    Icon(Icons.star, color: Colors.amber, size: 16.sp),
                    SizedBox(width: 4.w),
                    Text(
                      '4.8',
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
