import 'package:flutter/material.dart';

class MyTextTitle extends StatelessWidget {
  final String title;
  final double? fontSize;
  final FontWeight? fontWeight;
  final Color? color;
  final TextDecoration? decoration;
  const MyTextTitle({
    super.key,
    required this.title,
    required this.fontSize,
    required this.fontWeight,
    this.color,
    this.decoration,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: TextStyle(
        color: color,
        fontSize: fontSize,
        fontWeight: fontWeight,
        decoration: decoration,
      ),
    );
  }
}
