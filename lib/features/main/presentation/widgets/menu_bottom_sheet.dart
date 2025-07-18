import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul/core/constants/app_strings.dart';
import 'package:hulul/core/theme/app_text_styles.dart';
import 'package:hulul/features/main/presentation/bloc/home/home_cubit.dart';
import 'package:hulul/features/main/presentation/widgets/menu_item.dart';

class MenuBottomSheet extends StatelessWidget {
  const MenuBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 11.w, vertical: 5.h),
      child: Column(
        children: [
          Text("More", style: AppTextStyles.fontCairo18DarkBlueMedium),
          SizedBox(height: 10.h),
          BlocBuilder<HomeCubit, HomeState>(
            builder: (context, state) {
              return GridView.builder(
                      shrinkWrap: true, // important to wrap content height
                      physics:
                          NeverScrollableScrollPhysics(), // disable GridView own scrolling
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        childAspectRatio: 100.w / 120.h,
                        crossAxisSpacing: 22.w,
                        mainAxisSpacing: 18.h,
                      ),
                      itemCount:[...state.masterData?.cleanServices??[],...state.masterData?.maintainServices??[],...state.masterData?.otherServices??[]].length,
                      itemBuilder:
                          (context, index) => MenuItem(
                           service:[...state.masterData?.cleanServices??[],...state.masterData?.maintainServices??[],...state.masterData?.otherServices??[]][index] ,
                            index: index,
                          ),
                    );
            },
          ),
        ],
      ),
    );
  }
}
