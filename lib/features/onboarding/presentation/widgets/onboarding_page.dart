import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:keyvo/core/constants/images.dart';
import 'package:keyvo/core/themes/app_spacing.dart';
import 'package:keyvo/core/themes/app_text_styles.dart';

class OnboardingPage extends StatelessWidget {
  final String image;
  final String title;
  final String? description;

  const OnboardingPage({
    super.key,
    required this.image,
    required this.title,
    this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Image.asset(image, fit: BoxFit.cover),

        Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Colors.black54, Colors.black87],
            ),
          ),
        ),

        SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 16),

                // Logo
                Container(
                  width: 60.w,
                  height: 60.h,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    image: DecorationImage(image: AssetImage(Kimages.logo)),
                  ),
                ),

                SizedBox(height: AppSpacing.xl.h),
                Text(
                  title,
                  style: KtextStyles.h1.copyWith(color: Colors.white),
                ),

                if (description != null) ...[
                  SizedBox(height: 12.h),
                  Text(
                    description!,
                    style: KtextStyles.subtitleSmall.copyWith(
                      color: Colors.white,
                      fontSize: 13.sp,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                ],

                SizedBox(height: 28.h),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
