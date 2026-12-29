import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul/core/config/global_cubit/general_cubit.dart';
import 'package:hulul/core/constants/app_strings.dart';
import 'package:hulul/core/theme/app_colors.dart';
import 'package:hulul/core/widgets/custom_button.dart';
import 'package:hulul/features/orders/data/models/tasks_response.dart';
import 'package:hulul/features/orders/presentation/cubits/orders/orders_cubit.dart';
import 'package:hulul/features/orders/presentation/cubits/orders/orders_state.dart';

class StarRating extends StatefulWidget {
  final int maxRating;
  final TaskItem taskItem;

  final Function(int rating)? onRatingSelected;

  const StarRating({
    super.key,
    this.maxRating = 5,
    this.onRatingSelected,
    required this.taskItem,
  });

  @override
  State<StarRating> createState() => _StarRatingState();
}

class _StarRatingState extends State<StarRating> {
  int _selectedRating = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Star row
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(widget.maxRating, (index) {
            final starValue = index + 1;
            return GestureDetector(
              onTap: () {
                setState(() {
                  _selectedRating = starValue;
                });
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Icon(
                  starValue <= _selectedRating ? Icons.star : Icons.star_border,
                  color: AppColors.warning,
                  size: 35, // Larger stars
                ),
              ),
            );
          }),
        ),
        const SizedBox(height: 5),
        // Labels below first and last star
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(widget.maxRating, (index) {
            return Expanded(
              child: Align(
                alignment:
                    index == 0
                        ? Alignment.centerLeft
                        : index == widget.maxRating - 1
                        ? Alignment.centerRight
                        : Alignment.center,
                child:
                    index == 0
                        ? Text(
                          AppStrings.instance.bad,
                          style: TextStyle(color: AppColors.error),
                        )
                        : index == widget.maxRating - 1
                        ? Text(
                          AppStrings.instance.good,
                          style: TextStyle(color: AppColors.success),
                        )
                        : const SizedBox.shrink(),
              ),
            );
          }),
        ),
        SizedBox(height: 16.h),
        BlocBuilder<OrdersCubit, OrdersState>(
          builder: (context, state) {
            return CustomButton(
              text: AppStrings.instance.rateNow,
              onPressed:
                  state.isLoading
                      ? null
                      : () {
                        context.read<OrdersCubit>().rateService(
                          _selectedRating.toString(),
                          context.read<GeneralCubit>().state.token!,
                          widget.taskItem.id.toString(),
                          context
                              .read<GeneralCubit>()
                              .currentLocale
                              .languageCode,
                        );
                      },
            );
          },
        ),
      ],
    );
  }
}
