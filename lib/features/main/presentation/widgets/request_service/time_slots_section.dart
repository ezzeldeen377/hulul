import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul/core/common/models/work_interval.dart';
import 'package:hulul/core/config/global_cubit/general_cubit.dart';
import 'package:hulul/core/constants/app_strings.dart';
import 'package:hulul/core/theme/app_colors.dart';
import 'package:hulul/core/theme/app_text_styles.dart';
import 'package:hulul/features/main/presentation/bloc/request_service/request_service_cubit.dart';
import 'package:hulul/features/main/presentation/bloc/request_service/request_service_state.dart';
import 'package:intl/intl.dart';

class TimeSlotsSection extends StatelessWidget {
  const TimeSlotsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RequestServiceCubit, RequestServiceState>(
      builder: (context, state) {
        return Wrap(
          spacing: 10.w,
          runSpacing: 10.h,
          children: state.workIntervals.map((interval) => _buildTimeOption(interval, context)).toList(),
        );
      },
    );
  }
  Widget _buildTimeOption(WorkInterval interval, BuildContext context) {
    final locale = context.read<GeneralCubit>().currentLocale.languageCode;
    final timeRange = "${DateFormat.jm(locale).format(interval.start)} ${AppStrings.instance.to} ${DateFormat.jm(locale).format(interval.end)}";
    final isSelected = context.read<RequestServiceCubit>().state.isSelected(interval);
    return InkWell(
      onTap: () => context.read<RequestServiceCubit>().selectTime(interval),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.greenSuccess : AppColors.grey2,
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Text(
          timeRange,
          style: AppTextStyles.fontCairo12BlackMedium.copyWith(
            color: isSelected ? AppColors.white : AppColors.black,
          ),
        ),
      ),
    );
  }

}