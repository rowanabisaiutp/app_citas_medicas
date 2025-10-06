// widgets/custom_text_field.dart
import 'package:flutter/material.dart';
import './app_theme.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final IconData prefixIcon;
  final bool obscureText;
  final bool showSuffixIcon;
  final VoidCallback? onSuffixIconPressed;
  final String? Function(String?)? validator;
  final TextInputType? keyboardType;

  const CustomTextField({
    super.key,
    required this.controller,
    required this.label,
    required this.prefixIcon,
    this.obscureText = false,
    this.showSuffixIcon = false,
    this.onSuffixIconPressed,
    this.validator,
    this.keyboardType,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      decoration: AppTheme.textInputDecoration(label, prefixIcon).copyWith(
        suffixIcon: showSuffixIcon
            ? IconButton(
                icon: Icon(
                  obscureText ? Icons.visibility : Icons.visibility_off,
                  color: AppTheme.greyColor,
                ),
                onPressed: onSuffixIconPressed,
              )
            : null,
      ),
      validator: validator,
    );
  }
}