import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul/core/constants/app_strings.dart';
import 'package:hulul/core/theme/app_colors.dart';
import 'package:hulul/core/theme/app_text_styles.dart';
import 'package:hulul/features/complaints/data/models/complaint_model.dart';
import 'package:hulul/features/complaints/presentation/cubit/complaint_details_cubit.dart';
import 'package:hulul/features/complaints/presentation/cubit/complaints_cubit.dart'
    show ViewStatus;
import 'package:hulul/core/config/global_cubit/general_cubit.dart';
import 'package:hulul/core/utils/custom_toast.dart';

class ComplaintDetailsScreen extends StatefulWidget {
  final int complaintId;

  const ComplaintDetailsScreen({super.key, required this.complaintId});

  @override
  State<ComplaintDetailsScreen> createState() => _ComplaintDetailsScreenState();
}

class _ComplaintDetailsScreenState extends State<ComplaintDetailsScreen> {
  final replyController = TextEditingController();

  @override
  void initState() {
    super.initState();
    final generalCubit = context.read<GeneralCubit>();
    context.read<ComplaintDetailsCubit>().fetchComplaintDetails(
      id: widget.complaintId,
      token: generalCubit.state.token!,
      langCode: generalCubit.currentLocale.languageCode,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ComplaintDetailsCubit, ComplaintDetailsState>(
      listener: (context, state) {
        if (state.replyStatus == ViewStatus.success) {
          CustomToast.showSuccess(AppStrings.instance.replySent);
          replyController.clear();
        } else if (state.replyStatus == ViewStatus.failure) {
          CustomToast.showFailure(
            state.errorMessage ?? AppStrings.instance.tryAgain,
          );
        }
      },
      builder: (context, state) {
        if (state.status == ViewStatus.loading && state.complaint == null) {
          return const Scaffold(
            backgroundColor: AppColors.background,
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (state.status == ViewStatus.failure && state.complaint == null) {
          return Scaffold(
            backgroundColor: AppColors.background,
            body: Center(
              child: Text(state.errorMessage ?? AppStrings.instance.tryAgain),
            ),
          );
        }

        final complaint = state.complaint!;

        return Scaffold(
          backgroundColor: AppColors.background,
          appBar: AppBar(
            title: Text(
              AppStrings.instance.complaintDetails,
              style: AppTextStyles.fontCairo18SemiBlackBold,
            ),
            backgroundColor: AppColors.white,
            surfaceTintColor: AppColors.white,
            centerTitle: true,
          ),
          body: SingleChildScrollView(
            padding: EdgeInsets.all(16.r),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _HeaderSection(complaint: complaint),
                if (complaint.satisfactionRating != null) ...[
                  SizedBox(height: 16.h),
                  _SatisfactionSection(complaint: complaint),
                ],
                SizedBox(height: 24.h),
                if (complaint.responses != null &&
                    complaint.responses!.isNotEmpty) ...[
                  Text(
                    AppStrings.instance.adminResponse,
                    style: AppTextStyles.fontCairo16DarkBlackBold,
                  ),
                  SizedBox(height: 12.h),
                  ...complaint.responses!.map(
                    (r) => _ResponseItem(response: r),
                  ),
                  SizedBox(height: 24.h),
                ],
              ],
            ),
          ),
          bottomNavigationBar:
              complaint.status.toLowerCase() != 'closed'
                  ? _ReplySection(
                    controller: replyController,
                    isSending: state.replyStatus == ViewStatus.loading,
                    onSend: () {
                      if (replyController.text.isNotEmpty) {
                        final generalCubit = context.read<GeneralCubit>();
                        context.read<ComplaintDetailsCubit>().replyToComplaint(
                          id: complaint.id,
                          token: generalCubit.state.token!,
                          langCode: generalCubit.currentLocale.languageCode,
                          message: replyController.text,
                        );
                      }
                    },
                  )
                  : null,
        );
      },
    );
  }
}

class _HeaderSection extends StatelessWidget {
  final Complaint complaint;

  const _HeaderSection({required this.complaint});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                complaint.ticketNumber,
                style: AppTextStyles.fontCairo14DarkBlueMedium,
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: complaint.statusColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(4.r),
                ),
                child: Text(
                  complaint.statusText,
                  style: AppTextStyles.fontCairo12SemiBlackBold.copyWith(
                    color: complaint.statusColor,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          Text(
            complaint.subjectAr,
            style: AppTextStyles.fontCairo18SemiBlackBold,
          ),
          SizedBox(height: 8.h),
          Text(
            complaint.descriptionAr,
            style: AppTextStyles.fontCairo14DarkBlueMedium.copyWith(
              color: AppColors.black54,
            ),
          ),
          if (complaint.attachments.isNotEmpty) ...[
            SizedBox(height: 16.h),
            SizedBox(
              height: 80.h,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: complaint.attachments.length,
                itemBuilder: (context, index) {
                  return Container(
                    margin: EdgeInsets.only(right: 8.w),
                    width: 80.w,
                    height: 80.h,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8.r),
                      image: DecorationImage(
                        image: CachedNetworkImageProvider(
                          complaint.attachments[index].fileUrl,
                        ),
                        fit: BoxFit.cover,
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
          SizedBox(height: 12.h),
          Text(
            complaint.createdAt,
            style: AppTextStyles.fontCairo12TextGreyRegular,
          ),
        ],
      ),
    );
  }
}

class _SatisfactionSection extends StatelessWidget {
  final Complaint complaint;

  const _SatisfactionSection({required this.complaint});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: AppColors.greenSuccess.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.greenSuccess.withOpacity(0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.stars, color: AppColors.greenSuccess, size: 20.r),
              SizedBox(width: 8.w),
              Text(
                AppStrings.instance.rating,
                style: AppTextStyles.fontCairo14DarkBlueMedium.copyWith(
                  color: AppColors.greenSuccess,
                ),
              ),
              const Spacer(),
              Row(
                children: List.generate(
                  5,
                  (index) => Icon(
                    index < (complaint.satisfactionRating ?? 0)
                        ? Icons.star_rounded
                        : Icons.star_outline_rounded,
                    color: AppColors.warning,
                    size: 20.r,
                  ),
                ),
              ),
            ],
          ),
          if (complaint.clientFeedback != null &&
              complaint.clientFeedback!.isNotEmpty) ...[
            SizedBox(height: 12.h),
            Text(
              complaint.clientFeedback!,
              style: AppTextStyles.fontCairo14DarkBlueMedium,
            ),
          ],
        ],
      ),
    );
  }
}

class _ResponseItem extends StatelessWidget {
  final ComplaintResponse response;

  const _ResponseItem({required this.response});

  @override
  Widget build(BuildContext context) {
    final isAdmin = response.responseType == 'admin_response';
    final bgColor =
        isAdmin
            ? AppColors.orange.withOpacity(0.05)
            : AppColors.darkBlue.withOpacity(0.05);
    final borderColor =
        isAdmin
            ? AppColors.orange.withOpacity(0.1)
            : AppColors.darkBlue.withOpacity(0.1);
    final primaryColor = isAdmin ? AppColors.orange : AppColors.darkBlue;

    return Align(
      alignment:
          isAdmin
              ? AlignmentDirectional.centerStart
              : AlignmentDirectional.centerEnd,
      child: Container(
        margin: EdgeInsets.only(bottom: 12.h),
        padding: EdgeInsets.all(12.r),
        constraints: BoxConstraints(maxWidth: 0.85.sw),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: borderColor),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  response.responderName,
                  style: AppTextStyles.fontCairo14DarkBlueMedium.copyWith(
                    color: primaryColor,
                  ),
                ),
                SizedBox(width: 8.w),
                Text(
                  response.createdAt,
                  style: AppTextStyles.fontCairo12TextGreyRegular,
                ),
              ],
            ),
            SizedBox(height: 8.h),
            Text(
              response.message,
              style: AppTextStyles.fontCairo14DarkBlueMedium,
            ),
          ],
        ),
      ),
    );
  }
}

class _ReplySection extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback onSend;
  final bool isSending;

  const _ReplySection({
    required this.controller,
    required this.onSend,
    required this.isSending,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: AppColors.white,
        boxShadow: [
          BoxShadow(
            color: AppColors.subtleOverlay,
            offset: const Offset(0, -4),
            blurRadius: 10,
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          children: [
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.background,
                  borderRadius: BorderRadius.circular(24.r),
                ),
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: TextField(
                  controller: controller,
                  decoration: InputDecoration(
                    hintText: AppStrings.instance.reply,
                    border: InputBorder.none,
                    hintStyle: AppTextStyles.fontCairo14DarkBlueMedium.copyWith(
                      color: AppColors.grey,
                    ),
                  ),
                  maxLines: 4,
                  minLines: 1,
                ),
              ),
            ),
            SizedBox(width: 12.w),
            GestureDetector(
              onTap: isSending ? null : onSend,
              child: Container(
                padding: EdgeInsets.all(12.r),
                decoration: BoxDecoration(
                  color: AppColors.orange,
                  shape: BoxShape.circle,
                ),
                child:
                    isSending
                        ? SizedBox(
                          width: 20.r,
                          height: 20.r,
                          child: const CircularProgressIndicator(
                            strokeWidth: 2,
                            color: AppColors.white,
                          ),
                        )
                        : Icon(
                          Icons.send_rounded,
                          color: AppColors.white,
                          size: 20.r,
                        ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
