import 'package:flutter/material.dart';
import 'package:hungry_app/core/constants/app_color.dart';
import 'package:hungry_app/shared/custom_text.dart';

class CustomTxtfield extends StatelessWidget {
  const CustomTxtfield({super.key, required this.hint, this.icon});
  final String hint;
  final IconData? icon;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      decoration: InputDecoration(
        suffixIcon: icon != null ? Icon(icon, color: AppColor.primary) : null,
        hint: CustomText(text: hint, color: AppColor.primary),
        fillColor: Colors.white,
        filled: true,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
