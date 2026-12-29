import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hulul/core/config/global_cubit/general_cubit.dart';
import 'package:hulul/core/constants/app_icons.dart';
import 'package:hulul/core/constants/app_strings.dart';
import 'package:hulul/core/theme/app_colors.dart';
import 'package:hulul/core/theme/app_text_styles.dart';
import 'package:hulul/features/settings/data/models/payment_response.dart';
import 'package:intl/intl.dart';
import 'package:hulul/core/routes/app_routes.dart';
import 'package:hulul/core/helper/navigator.dart';
import 'package:hulul/core/widgets/custom_button.dart';
import 'package:hulul/features/settings/presentation/cubit/payments/payments_cubit.dart';

class PaymentItem extends StatelessWidget {
  const PaymentItem({super.key, required this.payment});
  final PaymentModel payment;
  @override
  Widget build(BuildContext context) {
    final dueDate = DateTime.tryParse(payment.dueDate) ?? DateTime.now();
    final isOverdue = DateTime.now().isAfter(dueDate);
    return Stack(
      children: [
        Container(
          margin: EdgeInsets.only(bottom: 8.h),
          padding: EdgeInsets.all(10.r),
          decoration: BoxDecoration(
            color:
                payment.status == PaymentStatus.paid
                    ? AppColors.greenSuccess.withAlpha(64)
                    : AppColors.white,
            borderRadius: BorderRadius.circular(10.r),
            border:
                payment.status == PaymentStatus.paid
                    ? null
                    : Border.all(color: AppColors.greenSuccess, width: 1.w),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(
                            vertical: 4.5.h,
                            horizontal: 8.w,
                          ),
                          decoration: BoxDecoration(
                            gradient: AppColors.dateBackground,
                            borderRadius: BorderRadius.circular(10.r),
                          ),
                          child: Column(
                            children: [
                              Text(
                                payment.paidDate.day.toString(),
                                style: AppTextStyles.fontInter7WhiteRegular,
                              ),
                              Text(
                                payment.status == PaymentStatus.paid
                                    ? DateFormat(
                                      'MMM',
                                      context
                                          .read<GeneralCubit>()
                                          .currentLocale
                                          .languageCode,
                                    ).format(payment.paidDate)
                                    : DateFormat(
                                      'MMM',
                                      context
                                          .read<GeneralCubit>()
                                          .currentLocale
                                          .languageCode,
                                    ).format(
                                      DateTime.tryParse(payment.dueDate) ??
                                          DateTime.now(),
                                    ),
                                style: AppTextStyles.fontInter7WhiteRegular,
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: 10.w),
                        Row(
                          children: [
                            Text(
                              payment.status == PaymentStatus.paid
                                  ? payment.paidAmount.toStringAsFixed(1)
                                  : payment.paymentAmount.toStringAsFixed(1),
                              style: AppTextStyles.fontUbuntu14LightTealRegular,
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
                    SizedBox(height: 10.h),
                    Text(
                      "${AppStrings.instance.paymentType} : ${payment.paymentOption.toString()}",
                      style: AppTextStyles.fontCairo12TextGreyRegular,
                    ),
                    if (payment.status != PaymentStatus.paid && isOverdue) ...[
                      SizedBox(height: 5.h),
                      Builder(
                        builder: (context) {
                          return Text(
                            "${AppStrings.instance.dueDate} : ${payment.dueDate} ${isOverdue ? AppStrings.instance.overdue : ""}",
                            style: AppTextStyles.fontCairo12TextGreyRegular
                                .copyWith(
                                  color:
                                      isOverdue
                                          ? AppColors.gradientOrangeDark
                                          : AppColors.textGrey,
                                  fontWeight:
                                      isOverdue ? FontWeight.bold : null,
                                ),
                          );
                        },
                      ),
                    ],
                  ],
                ),
              ),
              if (!(payment.status == PaymentStatus.paid)) ...[
                SizedBox(width: 10.w),
                CustomButton(
                  text: AppStrings.instance.payNow,
                  width: 110.w,
                  height: 36.h,
                  onPressed: () {
                    final paymentsCubit = context.read<PaymentsCubit>();
                    final generalCubit = context.read<GeneralCubit>();
                    final token = generalCubit.state.token;
                    final langCode = generalCubit.currentLocale.languageCode;

                    context
                        .pushNamed(
                          AppRoutes.paymentWebView,
                          arguments: payment.id,
                        )
                        .then((wasPaid) {
                          if (wasPaid == true && token != null) {
                            paymentsCubit.getPayments(token, langCode);
                          }
                        });
                  },
                  gradientColors: AppColors.primaryGradient,
                  borderRadius: BorderRadius.circular(50.r),
                ),
              ],
            ],
          ),
        ),
        if (payment.status == PaymentStatus.paid)
          PositionedDirectional(
            top: 0,
            end: 0,
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.greenSuccess,
                borderRadius: BorderRadiusDirectional.only(
                  topEnd: Radius.circular(10.r),
                  bottomStart: Radius.circular(10.r),
                ),
              ),
              padding: EdgeInsets.symmetric(vertical: 4.h, horizontal: 10.w),
              child: Text(
                AppStrings.instance.paid,
                style: AppTextStyles.fontCairo14WhiteRegular,
              ),
            ),
          ),
      ],
    );
  }
}
