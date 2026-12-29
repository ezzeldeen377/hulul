import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hulul/core/config/global_cubit/general_cubit.dart';
import 'package:hulul/core/constants/app_icons.dart';
import 'package:hulul/core/constants/app_strings.dart';
import 'package:hulul/core/helper/validators.dart';
import 'package:hulul/core/theme/app_colors.dart';
import 'package:hulul/core/widgets/custom_text_field.dart';
import 'package:hulul/features/main/presentation/bloc/request_service/request_service_cubit.dart';
import 'package:hulul/features/main/presentation/bloc/request_service/request_service_state.dart';

class DatePickerSection extends StatelessWidget {
  const DatePickerSection({super.key});

  @override
  Widget build(BuildContext context) {
  final cubit = context.read<RequestServiceCubit>();
    return BlocBuilder<RequestServiceCubit, RequestServiceState>(
      builder: (context, state) {
        return CustomTextField(
          hintText: AppStrings.instance.orderDate,
          validator: emptyValidator,
          controller: cubit.startDateController,
          suffixIcon: SvgPicture.asset(AppIcons.calendarColored),
          verticalPadding: 12,
          horizontalPadding: 10,
          readOnly: true,
          onTap: () async {
            final result = await showDatePicker(
              locale: context.read<GeneralCubit>().currentLocale,
              context: context,
              initialDate: DateTime.now(),
              firstDate: DateTime.now(), // Set firstDate to today to disable past dates
              lastDate: DateTime(2101),
              builder: (context, child) {
                return Theme(
                  data: Theme.of(context).copyWith(
                    colorScheme: ColorScheme.light(
                      primary: AppColors.gradientOrangeDark,
                        onPrimary: AppColors.white,
                        onSurface: AppColors.black,
                    ),
                    textButtonTheme: TextButtonThemeData(
                      style: TextButton.styleFrom(
                        foregroundColor:AppColors.black,
                      ),
                    ),
                  ),
                  child: child!,
                );
              },
            );
            if (result != null) cubit.selectDate(result);
          },
        );
      },
    );
  }
}