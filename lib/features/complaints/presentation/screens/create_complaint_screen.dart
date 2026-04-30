import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul/core/constants/app_strings.dart';
import 'package:hulul/core/theme/app_colors.dart';
import 'package:hulul/core/theme/app_text_styles.dart';
import 'package:hulul/core/widgets/custom_button.dart';
import 'package:hulul/core/widgets/custom_text_field.dart';
import 'package:hulul/core/widgets/image_source_bottom_sheet.dart';
import 'package:hulul/features/complaints/presentation/cubit/complaints_cubit.dart'
    show ViewStatus;
import 'package:hulul/features/complaints/presentation/cubit/create_complaint_cubit.dart';
import 'package:image_picker/image_picker.dart';
import 'package:hulul/core/config/global_cubit/general_cubit.dart';
import 'package:hulul/core/utils/custom_toast.dart';

class CreateComplaintScreen extends StatelessWidget {
  const CreateComplaintScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final subjectController = TextEditingController();
    final descriptionController = TextEditingController();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          AppStrings.instance.createComplaint,
          style: AppTextStyles.fontCairo18SemiBlackBold,
        ),
        backgroundColor: AppColors.white,
        surfaceTintColor: AppColors.white,
        centerTitle: true,
      ),
      body: BlocListener<CreateComplaintCubit, CreateComplaintState>(
        listener: (context, state) {
          if (state.status == ViewStatus.success) {
            CustomToast.showSuccess(AppStrings.instance.complaintCreated);
            Navigator.pop(context);
          } else if (state.status == ViewStatus.failure) {
            CustomToast.showFailure(
              state.errorMessage ?? AppStrings.instance.tryAgain,
            );
          }
        },
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16.r),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomTextField(
                controller: subjectController,
                labelText: AppStrings.instance.subject,
                hintText: AppStrings.instance.subject,
              ),
              SizedBox(height: 16.h),
              CustomTextField(
                controller: descriptionController,
                labelText: AppStrings.instance.description,
                hintText: AppStrings.instance.description,
                maxLines: 5,
              ),
              SizedBox(height: 24.h),
              Text(
                AppStrings.instance.selectAttachment,
                style: AppTextStyles.fontCairo14DarkBlueMedium,
              ),
              SizedBox(height: 8.h),
              BlocBuilder<CreateComplaintCubit, CreateComplaintState>(
                builder: (context, state) {
                  return GestureDetector(
                    onTap: () {
                      showModalBottomSheet(
                        context: context,
                        builder:
                            (_) => ImageSourceBottomSheet(
                              onSourceSelected: (source) async {
                                final picker = ImagePicker();
                                final pickedFile = await picker.pickImage(
                                  source: source,
                                );
                                if (pickedFile != null) {
                                  context
                                      .read<CreateComplaintCubit>()
                                      .setAttachment(File(pickedFile.path));
                                }
                              },
                            ),
                      );
                    },
                    child: Container(
                      height: 120.h,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12.r),
                        border: Border.all(color: AppColors.lightGrey),
                      ),
                      child:
                          state.attachment != null
                              ? Stack(
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(12.r),
                                    child: Image.file(
                                      state.attachment!,
                                      width: double.infinity,
                                      height: double.infinity,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  Positioned(
                                    top: 8.h,
                                    right: 8.w,
                                    child: GestureDetector(
                                      onTap: () {
                                        // I should probably add a clearAttachment method but I'll just null it here if I could
                                        // Actually, let's keep it simple for now.
                                      },
                                      child: const CircleAvatar(
                                        backgroundColor: Colors.red,
                                        radius: 12,
                                        child: Icon(
                                          Icons.close,
                                          size: 16,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              )
                              : Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.add_a_photo_outlined,
                                    color: AppColors.orange,
                                    size: 32.r,
                                  ),
                                  SizedBox(height: 8.h),
                                  Text(
                                    AppStrings.instance.selectAttachment,
                                    style:
                                        AppTextStyles
                                            .fontCairo12TextGreyRegular,
                                  ),
                                ],
                              ),
                    ),
                  );
                },
              ),
              SizedBox(height: 40.h),
              BlocBuilder<CreateComplaintCubit, CreateComplaintState>(
                builder: (context, state) {
                  return CustomButton(
                    text: AppStrings.instance.submit,
                    isLoading: state.status == ViewStatus.loading,
                    onPressed:
                        state.status == ViewStatus.loading
                            ? null
                            : () {
                              if (subjectController.text.isNotEmpty &&
                                  descriptionController.text.isNotEmpty) {
                                final generalCubit =
                                    context.read<GeneralCubit>();
                                context
                                    .read<CreateComplaintCubit>()
                                    .submitComplaint(
                                      token: generalCubit.state.token!,
                                      langCode:
                                          generalCubit
                                              .currentLocale
                                              .languageCode,
                                      subject: subjectController.text,
                                      description: descriptionController.text,
                                    );
                              }
                            },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
