import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:hulul/core/theme/app_colors.dart';

class CustomToast {
  static void showSuccess(String message) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: AppColors.primaryOrange,
      textColor: AppColors.white,
      fontSize: 16.0,
    );
  }

  static void showFailure(String message) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: AppColors.grey,
      textColor: AppColors.white,
      fontSize: 16.0,
    );
  }
}
