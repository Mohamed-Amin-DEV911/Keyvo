import 'package:flutter/material.dart';
import 'package:keyvo/core/themes/app_colors.dart';
import 'package:keyvo/core/themes/app_text_styles.dart';

class PrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;

  const PrimaryButton({super.key, required this.text, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    final isDisabled = onPressed == null;

    return SizedBox(
      height: 62,
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: isDisabled ? AppColors.disabled : AppColors.button,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(62),
          ),
        ),
        child: Text(
          text,
          style: AppTextStyles.button.copyWith(
            color: isDisabled ? AppColors.textSecondaryLight : Colors.white,
          ),
        ),
      ),
    );
  }
}
