import 'package:flutter/material.dart';

class PrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final Color? bgColor;
  final Color? textColor;
  final double? fontSize;
  final double? borderRadius;
  final double? maximumSize;
  final double? minimumSize;

  const PrimaryButton({
    Key? key,
    required this.text,
    this.onPressed,
    this.bgColor,
    this.textColor,
    this.fontSize,
    this.borderRadius,
    this.maximumSize,
    this.minimumSize,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: bgColor ?? const Color(0xFFE9D634),
        foregroundColor: textColor ?? Colors.black,
        minimumSize: Size(double.infinity, minimumSize ?? 50),
        maximumSize: Size(double.infinity, maximumSize ?? 50),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius ?? 8),
        ),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: fontSize ?? 16,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
