import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul/core/config/global_cubit/general_cubit.dart';
import 'package:hulul/core/constants/app_strings.dart';
import 'package:hulul/core/theme/app_colors.dart';
import 'package:hulul/core/theme/app_text_styles.dart';
import 'package:hulul/features/calender/presentation/cubit/calender_cubit.dart';
import 'package:hulul/features/calender/presentation/widgets/calender_custom_tab_bar.dart';
import 'package:hulul/features/calender/presentation/widgets/day_calender.dart';
import 'package:hulul/features/calender/presentation/widgets/month_calender.dart';
import 'package:hulul/features/calender/presentation/widgets/week_calender.dart';
import 'package:hulul/features/orders/presentation/cubits/orders/orders_state.dart';

class CalenderScreen extends StatefulWidget {
  const CalenderScreen({super.key});

  @override
  State<CalenderScreen> createState() => _CalenderScreenState();
}

class _CalenderScreenState extends State<CalenderScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    final calenderCubit = context.read<CalenderCubit>();
    final generalCubit = context.read<GeneralCubit>();

    final token = generalCubit.state.token!;
    final lang = generalCubit.currentLocale.languageCode;
    calenderCubit.getDaysTasks(DateTime.now(), token, lang, SortType.asc.name);
    _tabController.addListener(() {
      if (_tabController.indexIsChanging) return;

      final index = _tabController.index;

      if (index == 0) {
        calenderCubit.getDaysTasks(
          DateTime.now(),
          token,
          lang,
          SortType.asc.name,
        );
      } else if (index == 1) {
        calenderCubit.getWeekTasks(
          DateTime.now(),
          token,
          lang,
          SortType.asc.name,
        );
      } else if (index == 2) {
        calenderCubit.getMonthTasks(
          DateTime.now(),
          token,
          lang,
          SortType.asc.name,
        );
      }
      setState(() {});
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        title: Text(
          AppStrings.instance.calendar,
          style: AppTextStyles.fontCairo22BlackMedium,
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: Container(
              padding: EdgeInsets.only(right: 16.r, left: 16.r),
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(50.r),
                  topRight: Radius.circular(50.r),
                ),
              ),
              child: Column(
                children: [
                  CalenderCustomTabBar(controller: _tabController),
                  Expanded(
                    child: AnimatedSize(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,

                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 10.w),
                        decoration: BoxDecoration(
                          color: AppColors.background,
                          borderRadius: BorderRadiusDirectional.only(
                            topEnd: Radius.circular(
                              _tabController.index == 2 ? 0 : 25.r,
                            ),
                            topStart: Radius.circular(
                              _tabController.index == 0 ? 0 : 25.r,
                            ),
                          ),
                        ),
                        child: IndexedStack(
                          index: _tabController.index,
                          children: [
                            DayCalender(),
                            WeekCalender(),
                            MonthCalender(),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
