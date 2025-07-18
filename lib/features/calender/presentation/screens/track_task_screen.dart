import 'package:flutter/material.dart';
import 'package:flutter_dash/flutter_dash.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hulul/core/common/models/track_status.dart';
import 'package:hulul/core/constants/app_icons.dart';
import 'package:hulul/core/constants/app_strings.dart';
import 'package:hulul/core/helper/navigator.dart';
import 'package:hulul/core/theme/app_colors.dart';
import 'package:hulul/core/theme/app_text_styles.dart';
import 'package:hulul/features/calender/presentation/widgets/track_status_item.dart';
import 'package:hulul/features/orders/data/models/tasks_response.dart';

class TrackTaskScreen extends StatelessWidget {
  const TrackTaskScreen({super.key, required this.task});
  final TaskItem task;

  @override
  Widget build(BuildContext context) {
    List<TrackStatus> trackList = [
      TrackStatus(AppStrings.instance.requestedTask, AppIcons.requested),
      TrackStatus(AppStrings.instance.employeeComing, AppIcons.coming),
      TrackStatus(AppStrings.instance.employeeArrive, AppIcons.reached),
      TrackStatus(AppStrings.instance.finishTask, AppIcons.finihed),
    ];

    int coloredItems = 0;
    if (task.isPending||task.isWaiting) {
      coloredItems = 1;
    } else if (task.isOnTheWay) {
      coloredItems = 2;
    } else if (task.isArrived) {
      coloredItems = 3;
    } else if (task.isCompleted) {
      coloredItems = 4;
    }

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        title: Text(AppStrings.instance.trackEmployee,
            style: AppTextStyles.fontCairo22BlackMedium),
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            context.pop();
          },
          icon: Icon(Icons.arrow_back_ios_new),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(12.r),
        child: Column(
          children: [
            Card(
              elevation: 5,
              color: AppColors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 16.w),
                child: Column(
                  children: [
                    Container(
                      padding: EdgeInsets.all(12.r),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20.r),
                        border: Border.all(color: AppColors.greenSuccess),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 36.w,
                            height: 36.h,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              image: DecorationImage(
                                image: NetworkImage(
                                  "https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8dXNlciUyMHByb2ZpbGV8ZW58MHx8MHx8fDA%3D",
                                ),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          SizedBox(width: 10.w),
                          Column(
                            children: [
                              Text(
                                "ايمن السيد علي",
                                style: AppTextStyles.fontCairo16DarkBlackRegular,
                              ),
                              Text(
                                "+962 789125327",
                                style: AppTextStyles.fontCairo14GreyRegular,
                              ),
                            ],
                          ),
                          Spacer(),
                          InkWell(
                            onTap: () {},
                            borderRadius: BorderRadius.circular(30.r),
                            child: Container(
                              width: 32.w,
                              height: 32.h,
                              padding: EdgeInsets.all(7.r),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(color: AppColors.grey2),
                              ),
                              child: SvgPicture.asset(AppIcons.whatsapp),
                            ),
                          ),
                          SizedBox(width: 5.w),
                          InkWell(
                            onTap: () {},
                            borderRadius: BorderRadius.circular(30.r),
                            child: Container(
                              width: 32.w,
                              height: 32.h,
                              padding: EdgeInsets.all(7.r),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(color: AppColors.grey2),
                              ),
                              child: SvgPicture.asset(AppIcons.call),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 16.h),
                    Row(
                      children: [
                        SvgPicture.asset(AppIcons.clock),
                        SizedBox(width: 10.w),
                        Text(
                          AppStrings.instance.arrivalTime,
                          style: AppTextStyles.fontCairo14BlackRegular,
                        ),
                        Spacer(),
                        Text(
                          "${AppStrings.instance.min} 20",
                          style: AppTextStyles.fontCairo14DarkBlackMedium,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20.h),
            ListView.separated(
              shrinkWrap: true,
              itemCount: trackList.length,
              separatorBuilder: (context, index) => Row(
                children: [
                  SizedBox(width: 20.w),
                  Dash(
                    direction: Axis.vertical,
                    length: 30.h,
                    dashLength: 5,
                    dashGap: 5,
                    dashColor: index < coloredItems - 1
                        ? AppColors.greenSuccess
                        : AppColors.grey,
                  ),
                ],
              ),
              itemBuilder: (context, index) => TrackStatusItem(
                status: trackList[index],
                isColored: index < coloredItems,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
