import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'app_colors.dart';

class KtextStyles {
  // Headlines
  static final h1 = TextStyle(
    fontSize: 40.sp,
    fontWeight: FontWeight.w600,
    color: Kcolors.textPrimary,
  );

  static final h2 = TextStyle(
    fontSize: 30.sp,
    fontWeight: FontWeight.w600,
    color: Kcolors.textPrimary,
  );

  // Subtitles
  static final subtitleLarge = TextStyle(
    fontSize: 16.sp,
    fontWeight: FontWeight.w600,
    color: Kcolors.textPrimary,
  );

  static final subtitleSmall = TextStyle(
    fontSize: 14.sp,
    fontWeight: FontWeight.w500,
    color: Kcolors.textSecondary,
  );

  // Body
  static final bodyRegular = TextStyle(
    fontSize: 14.sp,
    fontWeight: FontWeight.w400,
    color: Kcolors.textPrimary,
  );

  static final bodyMedium = TextStyle(
    fontSize: 14.sp,
    fontWeight: FontWeight.w500,
    color: Kcolors.textPrimary,
  );

  // Button text
  static final buttonLarge = TextStyle(
    fontSize: 18.sp,
    fontWeight: FontWeight.w600,
    color: Colors.white,
  );

  static final buttonMedium = TextStyle(
    fontSize: 16.sp,
    fontWeight: FontWeight.w600,
    color: Colors.white,
  );

  static final buttonSmall = TextStyle(
    fontSize: 14.sp,
    fontWeight: FontWeight.w600,
    color: Colors.white,
  );
}
