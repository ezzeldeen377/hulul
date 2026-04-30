import 'package:flutter/material.dart';

class AppColors {
  // Primary colors
  static const Color transparent = Colors.transparent;
  static const Color white = Color(0xFFFFFFFF);
  static const Color orange = Color(0xFFFF5E2C);
  static const Color darkBlack = Color(0xFF1A1A1A);
  static const Color semiBlack = Color(0xFF2F3434);
  static const Color grey = Color(0xFF909090);
  static const Color primaryOrange = Color(0xFFF15929);
  static const Color deepBlack = Color(0xFF0D0D12);
  static const Color lightGrey = Color(0xFFDFE1E7);
  static const Color lighterGrey = Color(0xFFF7F7F7);
  static const Color deepGrey = Color(0xFFBEBEBE);
  static const Color lightblue = Color(0xFFCBD5E1);
  static const Color lightOrange = Color(0xFFFF845D);
  static const Color deepblue = Color(0xFF475569);
  static const Color asscentOrange = Color(0xFFF69722);
  static const Color lightPurple = Color(0xFFEEDDFF);
  static const Color lightestGrey = Color(0xFFE4E4E4);
  static const Color lightestBlue = Color(0xFFDDF5FF);
  static const Color textGrey = Color(0xFF868686);
  static const Color deepGreyBlue = Color(0xFF1A2530);
  static const Color darkBlue = Color(0xFF0E123E);
  static const Color lightPink = Color(0xFFFFDDDD);
  static const Color lightGrey2 = Color(0xFFF7F7F9);
  static const Color black = Color(0xFF000000);
  static const Color background = Color(0xFFF4F6F9);
  static const Color greenSuccess = Color(0xFF05D05D);
  static const Color lightGreyBackground = Color(0xFFE1E8FF);
  static const Color grey2 = Color(0xFFE0E0E0);
  static const Color lightBlue = Color(0xFF47A0E0);
  static const Color yellow = Color(0xFFFFC107);
  static const Color orange2 = Color(0xFFFF9700);
  static const Color lightTeal = Color(0xFF3B6066);
  static const Color blue = Color(0xFF0014F4);

  // Gradient colors
  static const Color gradientOrangeLight = Color(0xFFFF8E6A);
  static const Color gradientOrangeDark = Color(0xFFD24927);
  static const Color navBackground = Color(0xFFFFF9F9);

  static const Color cleanColor = Color(0xFFFCE9E4);
  static const Color paintColor = Color(0xFFE4F9F1);
  static const Color repairColor = Color(0xFFFFF2EF);
  static const Color washColor = Color(0xFFFAE4F4);
  static const Color orangelight = Color(0xFFFFE6C8);
  static const Color purpleLight = Color(0xFFE8E5FF);
  static const Color pinkLight = Color(0xFFFFF0FB);

  static const Color vacuumColor = Color(0xFFFFDDF6);

  // Gradient
  static const LinearGradient orangeGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    stops: [0.1, 0.9],
    colors: [gradientOrangeLight, gradientOrangeDark],
  );
  static const LinearGradient greenSuccessGradient = LinearGradient(
    begin: Alignment.bottomLeft,
    end: Alignment.topRight,
    colors: [Color(0xFFC0FFDB), white],
  );
  static const LinearGradient dateBackground = LinearGradient(
    colors: [Color(0xffCD4646), Color(0xffE57171), Color(0xffE87777)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    stops: [0, 0.57, 1],
  );
}
