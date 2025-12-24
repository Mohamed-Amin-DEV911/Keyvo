import 'package:flutter/material.dart';

class AppButtons {
  static const double _height = 62;
  static const double _radius = 62;

  static const TextStyle _textStyle = TextStyle(
    fontFamily: 'Roboto',
    fontSize: 16,
    fontWeight: FontWeight.w600,
    letterSpacing: 0,
  );

  /// 🔹 PRIMARY FILLED BUTTON
  static Widget primary({
    String? label,
    required VoidCallback? onPressed,
    double? width,
    Widget? icon,
  }) {
    return SizedBox(
      height: _height,
      width: width ?? double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF21292B),
          disabledBackgroundColor: const Color(0xFFEDEDED),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(_radius),
          ),
          elevation: 0,
        ),
        child:
            icon ??
            Text(label ?? "", style: _textStyle.copyWith(color: Colors.white)),
      ),
    );
  }

  /// 🔹 SECONDARY OUTLINE BUTTON
  static Widget secondary({
    String? label,
    required VoidCallback? onPressed,
    double? width,
    Widget? icon,
  }) {
    return SizedBox(
      height: _height,
      width: width ?? double.infinity,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          side: const BorderSide(color: Color(0xFFD7D7D7)),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(_radius),
          ),
          backgroundColor: Colors.transparent,
        ),
        child:
            icon ??
            Text(label ?? "", style: _textStyle.copyWith(color: Colors.black)),
      ),
    );
  }

  /// 🔹 DISABLED BUTTON
  static Widget disabled({required String label, double? width}) {
    return SizedBox(
      height: _height,
      width: width ?? double.infinity,
      child: ElevatedButton(
        onPressed: null,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFEDEDED),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(_radius),
          ),
          elevation: 0,
        ),
        child: Text(
          label,
          style: _textStyle.copyWith(color: const Color(0xFF7F7F7F)),
        ),
      ),
    );
  }
}
