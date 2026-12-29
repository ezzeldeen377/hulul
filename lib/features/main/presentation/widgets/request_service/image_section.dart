import 'dart:io';

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul/core/constants/app_strings.dart';
import 'package:hulul/core/helper/navigator.dart';
import 'package:hulul/core/theme/app_colors.dart';
import 'package:hulul/core/theme/app_text_styles.dart';
import 'package:hulul/core/widgets/view_full_image.dart';
import 'package:hulul/core/widgets/image_source_bottom_sheet.dart';
import 'package:hulul/features/main/presentation/bloc/request_service/request_service_cubit.dart';
import 'package:hulul/features/main/presentation/bloc/request_service/request_service_state.dart';
import 'package:image_picker/image_picker.dart';

class ImageSection extends StatelessWidget {
  const ImageSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 80.h,
      width: double.infinity,
      child: BlocBuilder<RequestServiceCubit, RequestServiceState>(
        builder: (context, state) {
          final images = state.selectedImages ?? [];
          return SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                if (images.isNotEmpty)
                  ...List.generate(
                    images.length,
                    (index) => Padding(
                      padding: EdgeInsets.symmetric(horizontal: 3.w),
                      child: GestureDetector(
                        onTap: () => context.push(ViewFullImage(
                          imageUrl: images[index].path,
                          tag: "image$index",
                        )),
                        child: Hero(
                          tag: "image$index",
                          child: Container(
                            width: 80.w,
                            height: 80.h,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10.r),
                              image: DecorationImage(
                                image: FileImage(File(images[index].path)),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                SizedBox(width: 6.w),
                DottedBorder(
                  radius: Radius.circular(7.r),
                  borderType: BorderType.RRect,
                  color: AppColors.greenSuccess,
                  strokeWidth: 0.5,
                  padding: EdgeInsets.zero,
                  dashPattern: const [5, 2],
                  child: GestureDetector(
                    onTap: () {
                      showModalBottomSheet(
                        context: context,
                        backgroundColor: AppColors.transparent,
                        builder: (_) => ImageSourceBottomSheet(
                          onSourceSelected: (ImageSource source) {
                            context.read<RequestServiceCubit>().pickAndAddImages(source: source);
                          },
                        ),
                      );
                    },
                    child: Container(
                      width: 80.w,
                      height: 80.h,
                      decoration: BoxDecoration(
                        color: AppColors.lightGreyBackground,
                        borderRadius: BorderRadius.circular(7.r),
                      ),
                      child: const Icon(Icons.add, color: AppColors.deepBlack),
                    ),
                  ),
                ),
                if (images.isEmpty)
                  Padding(
                    padding: EdgeInsetsDirectional.only(start: 10.w),
                    child: Text(AppStrings.instance.addImage, style: AppTextStyles.fontCairo14DarkBlueMedium),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}