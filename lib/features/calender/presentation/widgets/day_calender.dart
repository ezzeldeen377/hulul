import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul/core/config/global_cubit/general_cubit.dart';
import 'package:hulul/core/constants/app_strings.dart';
import 'package:hulul/core/theme/app_colors.dart';
import 'package:hulul/core/theme/app_text_styles.dart';
import 'package:hulul/core/widgets/custom_button.dart';
import 'package:hulul/features/calender/presentation/cubit/calender_cubit.dart';
import 'package:hulul/features/calender/presentation/cubit/calender_state.dart';
import 'package:hulul/features/calender/presentation/widgets/calender_task_item.dart';
import 'package:hulul/features/orders/data/models/tasks_response.dart';
import 'package:hulul/features/orders/presentation/cubits/orders/orders_state.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';

class DayCalender extends StatelessWidget {
  const DayCalender({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CalenderCubit>();
    final generalCubit = context.read<GeneralCubit>();

    return Column(
      children: [
        Container(
          margin: EdgeInsets.symmetric(vertical: 10.h),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(10.r),
          ),
          child: BlocBuilder<CalenderCubit, CalenderState>(
            builder: (context, state) {
              final taskDates =
                  state.dayTasks.map((e) {
                    return DateFormat('yyyy-MM-dd').format(e.startDate);
                  }).toSet();

              return TableCalendar(
                locale: generalCubit.currentLocale.languageCode,
                firstDay: DateTime.utc(2020, 1, 1),
                lastDay: DateTime.utc(2030, 12, 31),
                focusedDay: state.dayFocusedDay,
                calendarFormat: CalendarFormat.week,
                selectedDayPredicate:
                    (day) => isSameDay(state.daySelectedDay, day),
                enabledDayPredicate: (day) {
                  final today = DateTime.now();
                  return day.year == today.year &&
                      day.month == today.month &&
                      day.day == today.day;
                },
                onDaySelected: (selectedDay, focusedDay) {
                  if (!isSameDay(state.daySelectedDay, selectedDay)) {
                    cubit.onDaySelected(selectedDay);

                    cubit.getDaysTasks(
                      selectedDay,
                      generalCubit.state.token!,
                      generalCubit.currentLocale.languageCode,        SortType.asc.name

                    );
                  }
                },
                onPageChanged: (focusedDay) => cubit.onDaySelected(focusedDay),
                headerStyle: HeaderStyle(
                  titleCentered: true,
                  formatButtonVisible: false,
                  titleTextStyle: AppTextStyles.fontCairo12SemiBlackBold,
                ),
                calendarStyle: CalendarStyle(
                  selectedDecoration: BoxDecoration(
                    color: AppColors.orange,
                    shape: BoxShape.circle,
                  ),
                  todayDecoration: BoxDecoration(
                    color: AppColors.orange.withAlpha(100),
                    shape: BoxShape.circle,
                  ),
                ),
                calendarBuilders: CalendarBuilders(
                  dowBuilder: (context, day) {
                    return Center(
                      child: Text(
                        DateFormat.E(
                          generalCubit.currentLocale.languageCode,
                        ).format(day),
                        style: AppTextStyles.fontCairo10RegularBlue,
                      ),
                    );
                  },
                  markerBuilder: (context, day, events) {
                    final dayKey = DateFormat('yyyy-MM-dd').format(day);

                    // Check if this exact day has tasks
                    final tasksForDay =
                        state.dayTasks.where((task) {
                          final taskDate = DateFormat(
                            'yyyy-MM-dd',
                          ).format(task.startDate);
                          return taskDate == dayKey;
                        }).toList();

                    final havePending = tasksForDay.any(
                      (task) =>
                          task.isPending || task.isWaiting || task.isInProgress,
                    );
                    if (taskDates.contains(dayKey)) {
                      return Positioned(
                        bottom: 6,
                        child: Container(
                          width: 6.w,
                          height: 6.w,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color:
                                havePending
                                    ? AppColors.orange
                                    : AppColors.greenSuccess,
                          ),
                        ),
                      );
                    }

                    return const SizedBox.shrink();
                  },
                ),
              );
            },
          ),
        ),
        SizedBox(height: 4.h),
        Expanded(
          child: BlocBuilder<CalenderCubit, CalenderState>(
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
                      Text(state.message!),
                      const SizedBox(height: 16),
                      CustomButton(
                        text: AppStrings.instance.tryAgain,
                        onPressed: () {
                          cubit.getDaysTasks(
                            DateTime.now(),
                            generalCubit.state.token!,
                            generalCubit.currentLocale.languageCode, SortType.asc.name,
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
              if (state.filteredDayTasks.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(height: 16.h),
                      Text(
                        AppStrings.instance.noCalendarThisDay,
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
              final dayTasks = state.filteredDayTasks;
              return ListView.separated(
                itemCount: dayTasks.length,
                itemBuilder:
                    (context, index) =>
                        CalenderTaskItem(taskItem: dayTasks[index]),
                separatorBuilder: (context, index) => SizedBox(height: 10.h),
              );
            },
          ),
        ),
      ],
    );
  }
}
