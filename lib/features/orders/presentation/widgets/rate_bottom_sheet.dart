import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul/core/constants/app_strings.dart';
import 'package:hulul/core/di/di.dart';
import 'package:hulul/core/helper/navigator.dart';
import 'package:hulul/core/theme/app_text_styles.dart';
import 'package:hulul/core/utils/custom_toast.dart';
import 'package:hulul/core/widgets/custom_button.dart';
import 'package:hulul/features/main/presentation/widgets/star_rating.dart';
import 'package:hulul/features/orders/data/models/tasks_response.dart';
import 'package:hulul/features/orders/presentation/cubits/orders/orders_cubit.dart';
import 'package:hulul/features/orders/presentation/cubits/orders/orders_state.dart';

class RateBottomSheet extends StatelessWidget {
  const RateBottomSheet({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocListener<OrdersCubit, OrdersState>(
      listener: (context, state) {
        if (state.isSuccess) {
          context.pop(state.ratingTask);
        }
        if (state.isFailure) {
          CustomToast.showFailure(state.message);
        }
      },
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(height: 16.h),
            Text(
              AppStrings.instance.rateService,
              style: AppTextStyles.fontCairo18DarkBlueMedium,
            ),
            SizedBox(height: 16.h),
            BlocBuilder<OrdersCubit, OrdersState>(
              builder: (context, state) {
                return StarRating(taskItem: state.ratingTask!);
              },
            ),

            SizedBox(height: 50.h),
          ],
        ),
      ),
    );
  }
}
