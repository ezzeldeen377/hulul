import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hulul/core/constants/app_icons.dart';
import 'package:hulul/core/constants/app_images.dart';
import 'package:hulul/core/constants/app_strings.dart';
import 'package:hulul/core/helper/navigator.dart';
import 'package:hulul/core/routes/app_routes.dart';
import 'package:hulul/core/theme/app_colors.dart';
import 'package:hulul/core/theme/app_text_styles.dart';
import 'package:hulul/core/widgets/custom_button.dart';
import 'package:hulul/features/auth/presentation/cubit/verify/verify_cubit.dart';

class SuccessVerifyScreen extends StatelessWidget {
  const SuccessVerifyScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        surfaceTintColor: AppColors.white,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: AppColors.darkBlack),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 36.h),
        child: Column(
          children: [
            SvgPicture.asset(
              AppIcons.successVerifyLogo,
              height: 376.h,
              width: 376.w,
            ),
            SizedBox(height: 16.h),
            Text(
              AppStrings.instance.verificationSuccess,
              style: AppTextStyles.fontNotoSans25DarkBlackBold,
            ),
            Spacer(),
            CustomButton(
              gradientColors: AppColors.orangeGradient,
              text: AppStrings.instance.done,
              onPressed: () {
                context.pushNamed(
                  AppRoutes.createPassword,
                  arguments: {
                    "nationalId": context.read<VerifyCubit>().state.nationalId,
                    "isFromActive": context.read<VerifyCubit>().state.isFromActive,
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
