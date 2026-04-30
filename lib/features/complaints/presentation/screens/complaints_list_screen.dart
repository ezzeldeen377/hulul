import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul/core/constants/app_strings.dart';
import 'package:hulul/core/theme/app_colors.dart';
import 'package:hulul/core/theme/app_text_styles.dart';
import 'package:hulul/core/widgets/custom_button.dart';
import 'package:hulul/features/complaints/presentation/cubit/complaints_cubit.dart';
import 'package:hulul/features/complaints/presentation/widgets/complaint_card.dart';
import 'package:hulul/core/routes/app_routes.dart';
import 'package:hulul/core/config/global_cubit/general_cubit.dart';

class ComplaintsListScreen extends StatelessWidget {
  const ComplaintsListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final generalCubit = context.read<GeneralCubit>();
    final token = generalCubit.state.token!;
    final langCode = generalCubit.currentLocale.languageCode;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          AppStrings.instance.complaints,
          style: AppTextStyles.fontCairo18SemiBlackBold,
        ),
        backgroundColor: AppColors.white,
        surfaceTintColor: AppColors.white,
        centerTitle: true,
      ),
      body: BlocBuilder<ComplaintsCubit, ComplaintsState>(
        builder: (context, state) {
          switch (state.status) {
            case ViewStatus.loading:
              return const Center(child: CircularProgressIndicator());
            case ViewStatus.failure:
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(state.errorMessage ?? AppStrings.instance.tryAgain),
                    SizedBox(height: 16.h),
                    CustomButton(
                      text: AppStrings.instance.tryAgain,
                      onPressed:
                          () => context.read<ComplaintsCubit>().fetchComplaints(
                            token: token,
                            langCode: langCode,
                          ),
                      width: 150.w,
                    ),
                  ],
                ),
              );
            case ViewStatus.empty:
              return Center(
                child: Text(
                  AppStrings.instance.noComplaints,
                  style: AppTextStyles.fontCairo16DarkBlueMedium,
                ),
              );
            case ViewStatus.success:
              return ListView.builder(
                padding: EdgeInsets.all(16.r),
                itemCount: state.complaints.length,
                itemBuilder: (context, index) {
                  final complaint = state.complaints[index];
                  return ComplaintCard(
                    complaint: complaint,
                    onTap: () {
                      Navigator.pushNamed(
                        context,
                        AppRoutes.complaintDetails,
                        arguments: complaint.id,
                      ).then((_) {
                        context.read<ComplaintsCubit>().fetchComplaints(
                          token: token,
                          langCode: langCode,
                        );
                      });
                    },
                  );
                },
              );
            default:
              return const SizedBox.shrink();
          }
        },
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.all(16.r),
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: CustomButton(
          text: AppStrings.instance.createComplaint,

          onPressed: () {
            Navigator.pushNamed(context, AppRoutes.createComplaint).then((_) {
              context.read<ComplaintsCubit>().fetchComplaints(
                token: token,
                langCode: langCode,
              );
            });
          },
        ),
      ),
    );
  }
}
