import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:keyvo/core/themes/app_text_styles.dart';

class InputField extends StatelessWidget {
  const InputField({
    super.key,
    required this.controller,
    required this.label,
    required this.isPassword,
    required this.inputType,
    this.suffix,
    this.validator,
  });
  final TextEditingController controller;
  final String label;
  final bool isPassword;
  final TextInputType inputType;
  final Widget? suffix;
  final String? Function(String?)? validator;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: validator,
      controller: controller,
      cursorColor: Colors.black,
      obscureText: isPassword,
      keyboardType: inputType,
      style: KtextStyles.subtitleSmall,
      decoration: InputDecoration(
        contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        suffixIcon: suffix,
        // enabledBorder: OutlineInputBorder(
        //   borderRadius: BorderRadius.circular(10.r),
        //   borderSide: const BorderSide(color: Colors.black, width: 2),
        // ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.r),
          borderSide: const BorderSide(color: Colors.black, width: 2),
        ),
        hintText: label,
        hintStyle: KtextStyles.subtitleSmall,
      ),
    );
  }
}

class Validator {
  static String? emailValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required.';
    }
    // Very basic email pattern check
    final emailRegExp = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegExp.hasMatch(value)) {
      return 'Please enter a valid email address.';
    }
    return null;
  }

  static String? passwordValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required.';
    }
    if (value.length < 8) {
      return 'Password must be at least 8 characters long.';
    }
    if (!value.contains(RegExp(r'[A-Z]'))) {
      return 'Password must contain at least one uppercase letter.';
    }
    if (!value.contains(RegExp(r'[0-9]'))) {
      return 'Password must contain at least one number.';
    }
    if (!value.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) {
      return 'Password must contain at least one special character.';
    }
    return null;
  }

  static String? fullNameValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Full Name is required.';
    }
    if (value.trim().split(RegExp(r'\s+')).length < 2) {
      return 'Please enter both your first and last name.';
    }
    return null;
  }

  static String? phoneNumberValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Phone number is required.';
    }
    final phoneRegExp = RegExp(r'^\d{10,15}$');
    if (!phoneRegExp.hasMatch(value)) {
      return 'Please enter a valid phone number (10-15 digits).';
    }
    return null;
  }

  static String? otpValidator(String? value, {int length = 6}) {
    if (value == null || value.isEmpty) {
      return 'code is required.';
    }
    // final otpRegExp = RegExp(r'^\d+$');
    // if (!otpRegExp.hasMatch(value)) {
    //   return 'OTP must contain only numbers.';
    // }
    // if (value.length < 6) {
    //   print(value.length);
    //   return 'OTP must be exactly 6 digits.';
    // }
    return null;
  }
}
