import 'package:flutter/material.dart';

class CustomText1 extends StatelessWidget {
  const CustomText1({
    super.key,
    required this.text,
    required this.fontFamily,
    required this.color,
    required this.fontSize,
  });
  final String text, fontFamily;
  final Color color;
  final int fontSize;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(fontFamily: fontFamily, color: color, fontSize: fontSize.toDouble()),
    );
  }
}
