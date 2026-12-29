import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul/core/constants/app_strings.dart';
import 'package:hulul/core/di/di.dart';
import 'package:hulul/core/theme/app_colors.dart';
import 'package:hulul/core/theme/app_text_styles.dart';
import 'package:hulul/core/widgets/custom_app_bar.dart';
import 'package:hulul/core/widgets/custom_button.dart';
import 'package:hulul/features/main/presentation/bloc/offer/offer_cubit.dart';
import 'package:hulul/features/main/presentation/bloc/offer/offer_state.dart';
import 'package:hulul/features/main/presentation/widgets/offer_card.dart';

class OfferScreen extends StatelessWidget {
  const OfferScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final carouselController = CarouselSliderController();

    return BlocProvider(
      create:
          (context) =>
              getIt<OfferCubit>()..getOffers(AppStrings.instance.languageCode),
      child: Scaffold(
        backgroundColor: AppColors.white,
        appBar: CustomAppBar.homeAppBar(
          context,
          title: AppStrings.instance.offers,
        ),
        body: BlocBuilder<OfferCubit, OfferState>(
          builder: (context, state) {
            switch (state.status) {
              case ViewStatus.loading:
                return const Center(child: CircularProgressIndicator());
              case ViewStatus.failure:
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(state.errorMessage ?? "An error occurred"),
                      CustomButton(
                        text: AppStrings.instance.tryAgain,
                        onPressed:
                            () => context.read<OfferCubit>().getOffers(
                              AppStrings.instance.languageCode,
                            ),
                        gradientColors: AppColors.primaryGradient,
                        width: 200.w,
                        height: 40.h,
                      ),
                    ],
                  ),
                );
              case ViewStatus.empty:
                return const Center(child: Text("No offers found"));
              case ViewStatus.initial:
                return const SizedBox();
              case ViewStatus.success:
                return Column(
                  children: [
                    CarouselSlider.builder(
                      carouselController: carouselController,
                      itemCount: state.offers.length,
                      itemBuilder: (context, index, realIndex) {
                        return OfferCard(offer: state.offers[index]);
                      },
                      options: CarouselOptions(
                        aspectRatio: 328.w / 558.h,
                        height: 558.h,
                        viewportFraction: .8,
                        initialPage: 0,
                        enableInfiniteScroll: true,
                        reverse: false,
                        autoPlay: true,
                        autoPlayInterval: const Duration(seconds: 3),
                        autoPlayAnimationDuration: const Duration(
                          milliseconds: 800,
                        ),
                        autoPlayCurve: Curves.fastOutSlowIn,
                        enlargeCenterPage: true,
                        enlargeFactor: 0.2,
                        scrollDirection: Axis.horizontal,
                        onPageChanged: (index, reason) {
                          context.read<OfferCubit>().updateIndex(index);
                        },
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children:
                          state.offers.asMap().entries.map((entry) {
                            return GestureDetector(
                              onTap: () {
                                carouselController.animateToPage(entry.key);
                              },
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 300),
                                margin: EdgeInsets.symmetric(horizontal: 4.w),
                                width:
                                    state.currentIndex == entry.key
                                        ? 24.w
                                        : 8.w,
                                height: 8.h,
                                decoration: BoxDecoration(
                                  color:
                                      state.currentIndex == entry.key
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
          },
        ),
      ),
    );
  }
}
