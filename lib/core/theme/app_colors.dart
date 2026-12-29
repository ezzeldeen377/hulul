import 'package:flutter/material.dart';

class AppColors {
  // ── Primary Brand (#00232d) ──
  static const Color primary = Color(0xFF00232d);

  // ── Base ──
  static const Color transparent = Colors.transparent;
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color black54 = Color(0x8A000000);

  // ── Dark Text / Surfaces ──
  static const Color darkBlack = Color(0xFF1A1A1A);
  static const Color semiBlack = Color(0xFF2F3434);
  static const Color deepBlack = Color(0xFF0D0D12);
  static const Color deepGreyBlue = Color(0xFF1A2530);
  static const Color darkBlue = Color(0xFF0E123E);

  // ── Greys ──
  static const Color grey = Color(0xFF909090);
  static const Color textGrey = Color(0xFF868686);
  static const Color lightGrey = Color(0xFFDFE1E7);
  static const Color lighterGrey = Color(0xFFF7F7F7);
  static const Color lightestGrey = Color(0xFFE4E4E4);
  static const Color deepGrey = Color(0xFFBEBEBE);
  static const Color lightGrey2 = Color(0xFFF7F7F9);
  static const Color grey2 = Color(0xFFE0E0E0);
  static const Color borderGrey = Color(0xFFE0E4E8);
  static const Color lightFill = Color(0xFFF5F5F5);

  // ── Backgrounds ──
  static const Color background = Color(0xFFF4F6F9);
  static const Color lightGreyBackground = Color(0xFFE1E8FF);
  static const Color navBackground = Color(0xFFFFF9F9);

  // ── Semantic ──
  static const Color success = Color(0xFF05D05D);
  static const Color successLight = Color(0x1A4CAF50);
  static const Color error = Color(0xFFB71C1C);
  static const Color warning = Color(0xFFFFC107);
  static const Color info = skyBlue;

  // ── Accent ──
  static const Color yellow = Color(0xFFFFC107);
  static const Color purple = Color(0xFF9C27B0);
  static const Color lightPurple = Color(0xFFEEDDFF);
  static const Color purpleLight = Color(0xFFE8E5FF);
  static const Color lightPink = Color(0xFFFFDDDD);
  static const Color pinkLight = Color(0xFFFFF0FB);
  static const Color redLight = Color(0xFFFEEEF1);
  static const Color warningLight = Color(0xFFFFF4D3);
  static const Color orangeLightBg = Color(0xFFFFDDCE);
  static const Color subtleOverlay = Color(0x0D000000);
  static const Color lightTeal = Color(0xFF3B6066);

  // ── Blues ──
  static const Color skyBlue = Color(0xFF47A0E0);
  static const Color slateBlue = Color(0xFFCBD5E1);
  static const Color blue = Color(0xFF0014F4);
  static const Color deepBlue = Color(0xFF475569);
  static const Color lightestBlue = Color(0xFFDDF5FF);

  // ── Gradient ──
  static const Color gradientStart = Color(0xFF00232d);
  static const Color gradientEnd = Color(0xFF002d37);

  // ── Category Colors ──
  static const Color cleanColor = Color(0xFFFCE9E4);
  static const Color paintColor = Color(0xFFE4F9F1);
  static const Color repairColor = Color(0xFFFFF2EF);
  static const Color washColor = Color(0xFFFAE4F4);
  static const Color vacuumColor = Color(0xFFFFDDF6);

  static const List<Color> serviceColors = [
    Color(0xFFFFEEDB),
    Color(0xFFFFF7CD),
    Color(0xFFFDEBD0),
    Color(0xFFFEF5E7),
    Color(0xFFFDF3E1),
    Color(0xFFFAD7A1),
    Color(0xFFFFE4C4),
    Color(0xFFFFF5EE),
  ];

  // ── Backward Compat Aliases ──
  static const Color orange = primary;
  static const Color primaryOrange = primary;
  static const Color gradientOrangeLight = gradientStart;
  static const Color gradientOrangeDark = gradientEnd;
  static const Color greenSuccess = success;
  static const Color lightOrange = Color(0xFFFF845D);
  static const Color asscentOrange = Color(0xFFF69722);
  static const Color orange2 = Color(0xFFFF9700);
  static const Color orangelight = Color(0xFFFFE6C8);
  static const Color deepblue = deepBlue;
  static const Color lightblue = slateBlue;
  static const Color lightBlue = skyBlue;

  // ── Gradients ──
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    stops: [0.1, 0.9],
    colors: [gradientStart, gradientEnd],
  );
  static const LinearGradient orangeGradient = primaryGradient;

  static const LinearGradient successGradient = LinearGradient(
    begin: Alignment.bottomLeft,
    end: Alignment.topRight,
    colors: [Color(0xFFC0FFDB), white],
  );
  static const LinearGradient greenSuccessGradient = successGradient;

  static const LinearGradient dateBackground = LinearGradient(
    colors: [primary, gradientEnd],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
