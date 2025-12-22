import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTextStyles {
  static final h1 = GoogleFonts.roboto(
    fontSize: 50,
    fontWeight: FontWeight.w600,
  );

  static final h2 = GoogleFonts.roboto(
    fontSize: 30,
    fontWeight: FontWeight.w600,
  );

  static final body = GoogleFonts.roboto(
    fontSize: 14,
    fontWeight: FontWeight.w400,
  );

  static final subtitle = GoogleFonts.roboto(
    fontSize: 16,
    fontWeight: FontWeight.w600,
  );

  static final button = GoogleFonts.roboto(
    fontSize: 16,
    fontWeight: FontWeight.w600,
  );

  static TextStyle onPrimaryLight = button.copyWith(color: Colors.white);

  static TextStyle onPrimaryDark = button.copyWith(color: Colors.black);

  static final onboardingTitle = GoogleFonts.roboto(
    fontSize: 48,
    fontWeight: FontWeight.w900,
    color: Colors.white,
    height: 1.2,
  );

  static final onboardingSubtitle = GoogleFonts.roboto(
    fontSize: 16,
    fontWeight: FontWeight.normal,
    color: Colors.white,
    height: 1.6,
  );
}
