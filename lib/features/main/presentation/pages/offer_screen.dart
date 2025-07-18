import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hulul/core/constants/app_icons.dart';
import 'package:hulul/core/constants/app_images.dart';
import 'package:hulul/core/constants/app_strings.dart';
import 'package:hulul/core/theme/app_colors.dart';
import 'package:hulul/core/theme/app_text_styles.dart';

class OfferScreen extends StatefulWidget {
  const OfferScreen({super.key});

  @override
  State<OfferScreen> createState() => _OfferScreenState();
}

class _OfferScreenState extends State<OfferScreen> {
  final CarouselSliderController _controller = CarouselSliderController();
  int _currentIndex = 0;

  List items = [1, 2, 3, 4];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        title: Text(
          AppStrings.instance.offers,
          style: AppTextStyles.fontCairo22BlackMedium,
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          CarouselSlider.builder(
            carouselController: _controller,
            itemCount: items.length,
            itemBuilder:
                (context, index, realIndex) => Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(32.r),
                    color: AppColors.black,
                  ),
                  padding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 5.h,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          Image.asset(
                            AppImages.offerBackground,
                            height: 332.h,

                            fit: BoxFit.fill,
                          ),
                          Positioned(
                            bottom: 0,
                            child: Column(
                              children: [
                                Text(
                                  AppStrings.instance.maintanceOffers,
                                  style: AppTextStyles.fontCairo20WhiteBlack,
                                ),
                                SizedBox(height: 9.h),
                                Row(
                                  children: [
                                    Text(
                                      "00.00",
                                      style:
                                          AppTextStyles.fontCairo22WhiteMedium,
                                    ),
                                    SizedBox(width: 5.w),
                                    SvgPicture.asset(
                                      AppIcons.sar,
                                      colorFilter: ColorFilter.mode(
                                        AppColors.white,
                                        BlendMode.srcIn,
                                      ),
                                    ),
                                  ],
                                ),
                                Image.asset(AppImages.offerImage),
                              ],
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 15.h),
                      Row(
                        children: [
                          SvgPicture.asset(AppIcons.star),
                          SizedBox(width: 5.w),
                          Text(
                            AppStrings.instance.abourOffer,
                            style: AppTextStyles.fontCairo16WhiteRegular,
                          ),
                        ],
                      ),
                      SizedBox(height: 15.h),
                      Row(
                        children: [
                          SvgPicture.asset(AppIcons.star),
                          SizedBox(width: 5.w),
                          Text(
                            AppStrings.instance.abourOffer,
                            style: AppTextStyles.fontCairo16WhiteRegular,
                          ),
                        ],
                      ),
                      SizedBox(height: 15.h),
                      Row(
                        children: [
                          SvgPicture.asset(AppIcons.star),
                          SizedBox(width: 5.w),
                          Text(
                            AppStrings.instance.abourOffer,
                            style: AppTextStyles.fontCairo16WhiteRegular,
                          ),
                        ],
                      ),
                      Spacer(),
                      SizedBox(
                        width: double.infinity,
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                AppColors.gradientOrangeLight,
                                AppColors.gradientOrangeDark,
                              ],
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                            ),
                            borderRadius: BorderRadius.circular(50.r),
                          ),
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.transparent,
                              shadowColor: Colors.transparent,
                              padding: EdgeInsets.symmetric(vertical: 15.h),
                            ),
                            onPressed: () {},
                            child: Text(
                              AppStrings.instance.showDetails,
                              style: AppTextStyles.fontCairo16WhiteSemiBold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
            options: CarouselOptions(
              aspectRatio: 328.w / 558.h,
              height: 558.h,
              viewportFraction: .8,
              initialPage: 0,
              enableInfiniteScroll: true,
              reverse: false,
              autoPlay: true,
              autoPlayInterval: const Duration(seconds: 3),
              autoPlayAnimationDuration: const Duration(milliseconds: 800),
              autoPlayCurve: Curves.fastOutSlowIn,
              enlargeCenterPage: true,
              enlargeFactor: 0.2,
              scrollDirection: Axis.horizontal,
              onPageChanged: (index, reason) {
                setState(() {
                  _currentIndex = index;
                });
              },
            ),
          ),
          SizedBox(height: 8.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children:
                items.asMap().entries.map((entry) {
                  return GestureDetector(
                    onTap: () {
                      _controller.animateToPage(
                        entry.key,
                      ); // ✅ Navigate to tapped index
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      margin: EdgeInsets.symmetric(horizontal: 4.w),
                      width: _currentIndex == entry.key ? 24.w : 8.w,
                      height: 8.h,
                      decoration: BoxDecoration(
                        color:
                            _currentIndex == entry.key
                                ? AppColors.gradientOrangeDark
                                : AppColors.lightblue,
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                    ),
                  );
                }).toList(),
          ),
        ],
      ),
    );
  }
}
