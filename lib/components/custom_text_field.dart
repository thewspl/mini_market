import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';
class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final IconData prefixIcon;
  final bool obscureText;
  final Widget? suffixIcon;
  final String? errorText;
  final TextInputAction textInputAction;
  final void Function(String)? onSubmitted;
  const CustomTextField({
    super.key,
    required this.controller,
    required this.hintText,
    required this.prefixIcon,
    this.obscureText = false,
    this.suffixIcon,
    this.errorText,
    this.textInputAction = TextInputAction.next,
    this.onSubmitted,
  });
  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      obscureText: obscureText,
      textInputAction: textInputAction,
      onSubmitted: onSubmitted,
      style: const TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.w400,
        color: AppColors.textPrimary,
      ),
      decoration: InputDecoration(
        hintText: hintText,
        errorText: errorText,
        prefixIcon: Icon(
          prefixIcon,
          color: AppColors.textTertiary,
          size: 22,
        ),
        suffixIcon: suffixIcon,
      ),
    );
  }
}
