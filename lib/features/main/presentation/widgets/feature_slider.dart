import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul/core/constants/app_images.dart';
import 'package:hulul/core/theme/app_colors.dart';
import 'package:hulul/features/main/presentation/widgets/feature_slider_item.dart';

class FeatureSlider extends StatefulWidget {
  const FeatureSlider({super.key});

  @override
  State<FeatureSlider> createState() => _FeatureSliderState();
}

class _FeatureSliderState extends State<FeatureSlider> {
  final CarouselSliderController _controller =
      CarouselSliderController(); // ✅ Correct controller
  int _currentIndex = 0;
  final List<String> items = [
    AppImages.bannar1,
    AppImages.bannar2,
    AppImages.bannar3,
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CarouselSlider.builder(
          carouselController: _controller,
          itemCount: items.length,
          itemBuilder:
              (context, index, realIndex) =>
                  FeatureSliderItem(image: items[index]),
          options: CarouselOptions(
            aspectRatio: 264.w / 130.h,
            height: 130.h,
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
    );
  }
}
