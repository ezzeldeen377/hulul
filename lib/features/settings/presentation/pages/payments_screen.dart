import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hulul/core/config/global_cubit/general_cubit.dart';
import 'package:hulul/core/constants/app_icons.dart';
import 'package:hulul/core/constants/app_strings.dart';
import 'package:hulul/core/helper/navigator.dart';
import 'package:hulul/core/theme/app_colors.dart';
import 'package:hulul/core/theme/app_text_styles.dart';
import 'package:hulul/core/widgets/custom_app_bar.dart';
import 'package:hulul/core/widgets/custom_button.dart';
import 'package:hulul/features/settings/presentation/cubit/payments/payments_cubit.dart';
import 'package:hulul/features/settings/presentation/cubit/payments/payments_state.dart';
import 'package:hulul/features/settings/presentation/widgets/payments/payment_item.dart';

class PaymentsScreen extends StatelessWidget {
  const PaymentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<PaymentsCubit>();
    final generalCubit = context.read<GeneralCubit>();
    return Scaffold(
      backgroundColor: AppColors.white,

      appBar: CustomAppBar.homeAppBar(
        context,
        title: AppStrings.instance.payment,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10.w),
        child: BlocBuilder<PaymentsCubit, PaymentsState>(
          builder: (context, state) {
            if (state.isLoading) {
              return Center(
                child: CircularProgressIndicator(
                  color: AppColors.gradientOrangeDark,
                  backgroundColor: AppColors.grey,
                  strokeWidth: 5.r,
                ),
              );
            }
            if (state.isError) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(state.errorMessage!),
                    const SizedBox(height: 16),
                    CustomButton(
                      text: AppStrings.instance.tryAgain,
                      onPressed: () {
                        cubit.getPayments(
                          generalCubit.state.token!,
                          generalCubit.currentLocale.languageCode,
                        );
                      },
                      gradientColors: AppColors.primaryGradient,
                      width: 200.w,
                      height: 40.h,
                    ),
                  ],
                ),
              );
            }

            return Column(
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: AppColors.background,
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  padding: EdgeInsets.symmetric(
                    horizontal: 10.w,
                    vertical: 16.h,
                  ),
                  child: Column(
                    children: [
                      Text(
                        AppStrings.instance.totalNeedToPay,
                        style: AppTextStyles.fontCairo24DarkBlueBold,
                      ),
                      SizedBox(height: 10.h),
                      Container(
                        decoration: BoxDecoration(
                          color: AppColors.greenSuccess.withAlpha(51),
                          borderRadius: BorderRadius.circular(20.r),
                        ),
                        padding: EdgeInsets.symmetric(vertical: 13.h),

                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              ((state.payments?.data.totalPaid ?? 0) +
                                      (state.payments?.data.remainingAmount ??
                                          0))
                                  .toStringAsFixed(1),
                              style: AppTextStyles.fontUbuntu22LightTealMedium,
                            ),
                            SizedBox(width: 5.w),
                            SvgPicture.asset(AppIcons.sar),
                          ],
                        ),
                      ),
                      SizedBox(height: 10.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Text(
                                AppStrings.instance.paid,
                                style: AppTextStyles.fontCairo14DarkBlueRegular,
                              ),
                              SizedBox(width: 10.w),
                              Text(
                                (state.payments?.data.totalPaid ?? 0)
                                    .toStringAsFixed(1),
                                style: AppTextStyles.fontCairo14DarkBlueBold,
                              ),
                              SizedBox(width: 4.w),
                              SvgPicture.asset(
                                AppIcons.sar,
                                width: 18.w,
                                height: 18.h,
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Text(
                                AppStrings.instance.left,
                                style: AppTextStyles.fontCairo14DarkBlueRegular,
                              ),
                              SizedBox(width: 10.w),
                              Text(
                                (state.payments?.data.remainingAmount ?? 0)
                                    .toStringAsFixed(1),
                                style: AppTextStyles.fontCairo14DarkBlueBold,
                              ),
                              SizedBox(width: 4.w),
                              SvgPicture.asset(
                                AppIcons.sar,
                                width: 18.w,
                                height: 18.h,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 10.h),
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.background,
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    padding: EdgeInsets.symmetric(
                      horizontal: 10.w,
                      vertical: 16.h,
                    ),
                    child: DefaultTabController(
                      length: 1,
                      child: Column(
                        children: [
                          TabBar(
                            tabAlignment: TabAlignment.start,
                            isScrollable: true,
                            indicatorColor: AppColors.gradientOrangeDark,
                            labelColor: AppColors.lightTeal,
                            unselectedLabelColor: AppColors.grey,
                            labelStyle:
                                AppTextStyles.fontCairo18LightTealSemiBold,
                            unselectedLabelStyle:
                                AppTextStyles.fontCairo16DeepBlueGreyRegular,
                            tabs: [Tab(text: AppStrings.instance.payments)],
                          ),
                          SizedBox(height: 16.h),
                          Expanded(
                            child: TabBarView(
                              children: [
                                if (state
                                        .payments
                                        ?.data
                                        .paymentHistory
                                        .isNotEmpty ??
                                    false)
                                  ListView.builder(
                                    itemCount:
                                        state
                                            .payments
                                            ?.data
                                            .paymentHistory
                                            .length,
                                    itemBuilder: (context, index) {
                                      return PaymentItem(
                                        payment:
                                            state
                                                .payments!
                                                .data
                                                .paymentHistory[index],
                                      );
                                    },
                                  )
                                else
                                  Center(
                                    child: Text(
                                      AppStrings
                                          .instance
                                          .thereIsNoPaymentsHistory,
                                    ),
                                  ),

                                // Payment Methods Tab
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
