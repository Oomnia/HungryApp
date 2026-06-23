import 'package:flutter/material.dart';

class CustomText extends StatelessWidget {
  const CustomText( {
    super.key,
    required this.text,
    this.size,
    this.color,
    this.fweight,
  });
  final String text;
  final double? size;
  final Color? color;
  final FontWeight? fweight;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        color: color ?? Colors.white,
        fontSize: size ?? 16,
        fontWeight: fweight ?? FontWeight.normal,
      ),
    );
  }
}
