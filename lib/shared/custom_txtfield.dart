import 'package:flutter/material.dart';
import 'package:hungry_app/core/constants/app_color.dart';
import 'package:hungry_app/shared/custom_text.dart';

class CustomTxtfield extends StatefulWidget {
  const CustomTxtfield({
    super.key,
    required this.hint,
    this.icon,
    required this.isPassword,
    required this.controller,
  });
  final String hint;
  final IconData? icon;
  final bool isPassword;
  final TextEditingController controller;

  @override
  State<CustomTxtfield> createState() => _CustomTxtfieldState();
}

class _CustomTxtfieldState extends State<CustomTxtfield> {
  late bool _obsecureText;

  @override
  void initState() {
    super.initState();
    _obsecureText = widget.isPassword;
  }

  void _toggleObsecureText() {
    setState(() {
      _obsecureText = !_obsecureText;
    });
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      validator: (v) {
        if (v == null || v.isEmpty) {
          return 'Please Fill ${widget.hint}';
        }
        null;
      },
      obscureText: _obsecureText,
      decoration: InputDecoration(
        suffixIcon: widget.icon != null
            ? IconButton(
                onPressed: _toggleObsecureText,
                icon: Icon(widget.icon),
              )
            : null,
        //suffixIcon: icon != null ? Icon(icon, color: AppColor.primary) : null,
        hint: CustomText(text: widget.hint, color: AppColor.primary),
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
