import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul/core/config/global_cubit/general_cubit.dart';
import 'package:hulul/core/constants/app_strings.dart';
import 'package:hulul/core/theme/app_colors.dart';
import 'package:hulul/core/widgets/custom_button.dart';
import 'package:hulul/features/orders/data/models/task_item_model.dart';
import 'package:hulul/features/orders/presentation/cubits/orders/orders_cubit.dart';
import 'package:hulul/features/orders/presentation/cubits/orders/orders_state.dart';
import 'package:hulul/features/orders/presentation/widgets/not_start_order_item.dart';

class NotStartOrdersList extends StatelessWidget {
  const NotStartOrdersList({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<OrdersCubit>();

    final generalCubit = context.read<GeneralCubit>();
   
    return BlocBuilder<OrdersCubit, OrdersState>(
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
        if (state.isFailure) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(state.message),
                const SizedBox(height: 16),
                CustomButton(
                  text: AppStrings.instance.tryAgain,
                  onPressed: () {
                    cubit.getPendingOrders(
                      generalCubit.state.token!,
                      generalCubit.currentLocale.languageCode, SortType.dec.name,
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
        if (state.waitingOrders.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.hourglass_empty, size: 64.r, color: AppColors.grey),
                SizedBox(height: 16.h),
                Text(
                  AppStrings.instance.noOrdersTillNow,
                  style: TextStyle(
                    fontSize: 18.sp,
                    color: AppColors.grey,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          );
        }
        final waitingTasks = state.waitingOrders;
        return ListView.separated(
                    padding: EdgeInsets.symmetric(vertical: 10.h),

          separatorBuilder: (context, index) => SizedBox(height: 16.h),
          itemCount: waitingTasks.length,
          itemBuilder:
              (context, index) =>
                  NotStartOrderItem(taskItem: waitingTasks[index]),
        );
      },
    );
  }
}
