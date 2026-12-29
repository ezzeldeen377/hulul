import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul/core/theme/app_colors.dart';
import 'package:hulul/core/theme/app_text_styles.dart';

class CustomRoundedButton extends StatelessWidget {
  final String title;
  final VoidCallback onTap;
  final Color backgroundColor;
  final Color borderColor;
  final Color textColor;
  final double borderRadius;
  final EdgeInsetsGeometry padding;
  final TextStyle? textStyle;
  final bool isLoading;

  const CustomRoundedButton({
    super.key,
    required this.title,
    required this.onTap,
    this.backgroundColor = AppColors.successLight,
    this.borderColor = AppColors.transparent,
    this.textColor = AppColors.greenSuccess,
    this.borderRadius = 50,
    this.padding = const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
    this.textStyle,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: isLoading ? null : onTap,
      borderRadius: BorderRadius.circular(borderRadius.r),
      child: Container(
        padding: padding,
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(borderRadius.r),
          border: Border.all(color: borderColor),
        ),
        child: Center(
          child: isLoading
              ? SizedBox(
                  width: 30.w,
                  height: 30.w,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(textColor),
                  ),
                )
              : Text(
                  title,
                  style: textStyle ??
                      AppTextStyles.fontCairo18WhiteMedium.copyWith(
                        color: textColor,
                      ),
                ),
        ),
      ),
    );
  }
}
