import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hulul/core/theme/app_colors.dart';
import 'package:hulul/core/theme/app_text_styles.dart';

class CustomTextField extends StatelessWidget {
  final String? labelText;
  final String? hintText;
  final TextEditingController? controller;
  final bool obscureText;
  final Color? filledColor;
  final TextInputType keyboardType;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final bool readOnly;
  final bool? isEnabled;
  final int? maxLength;
  final double? height;
  final double? borderRadius;
  final String? initValue;
  final int? maxLines;
  final double? verticalPadding;
  final double? horizontalPadding;
  final void Function()? onTap;

  const CustomTextField({
    super.key,
    this.labelText,
    this.hintText,
    this.onTap,
    this.controller,
    this.maxLines,
    this.verticalPadding,
    this.horizontalPadding,
    this.obscureText = false,
    this.keyboardType = TextInputType.text,
    this.validator,
    this.initValue,
    this.onChanged,
    this.prefixIcon,
    this.suffixIcon,
    this.readOnly = false,
    this.filledColor,
    this.maxLength,
    this.isEnabled = true,
    this.height,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: TextFormField(
        initialValue: initValue,
        onTapOutside: (event) {
          FocusManager.instance.primaryFocus?.unfocus();
        },
        controller: controller,
        maxLength: maxLength,
        obscureText: obscureText,
        keyboardType: keyboardType,
        style: AppTextStyles.fontNotoSans12DeppBlackRegular,
        validator: validator,
        onChanged: onChanged,
        enabled: isEnabled,
        readOnly: readOnly,
        maxLines: maxLines,
        onTap: onTap,
        decoration: InputDecoration(
          labelText: labelText,
          hintText: hintText,
          filled: true,
          fillColor: filledColor ?? AppColors.white,
          prefixIcon: prefixIcon,
          hintStyle: AppTextStyles.fontNotoSans12DeppBlackRegular.copyWith(
            color: AppColors.grey,
          ),
          suffixIcon: Padding(
            padding: EdgeInsets.all(10.0.r),
            child: suffixIcon,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? 10.r),
            borderSide: const BorderSide(color: AppColors.lightGrey, width: 1),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? 10.r),
            borderSide: const BorderSide(color: AppColors.lightGrey, width: 1),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? 10.r),
            borderSide: const BorderSide(
              color: AppColors.gradientOrangeDark,
              width: 1,
            ),
          ),
          disabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? 10.r),
            borderSide: const BorderSide(color: AppColors.grey2, width: 1),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? 10.r),
            borderSide: const BorderSide(color: AppColors.error, width: 1.0),
          ),
          contentPadding: EdgeInsets.symmetric(
            horizontal: verticalPadding?.w ?? 16.0.w,
            vertical: horizontalPadding?.h ?? 16.0.h,
          ),
        ),
      ),
    );
  }
}
