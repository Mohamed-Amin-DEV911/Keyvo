import 'package:flutter/material.dart';
import 'package:keyvo/core/themes/app_colors.dart';
import 'package:keyvo/core/themes/app_radius.dart';
import 'package:keyvo/core/themes/app_text_styles.dart';

class DisabledButton extends StatelessWidget {
  final String label;

  const DisabledButton({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 62,
      width: double.infinity,
      child: Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: AppColors.disabled,
          borderRadius: BorderRadius.circular(AppRadius.button),
        ),
        child: Text(
          label,
          style: AppTextStyles.button.copyWith(
            color: AppColors.textSecondaryLight,
          ),
        ),
      ),
    );
  }
}
