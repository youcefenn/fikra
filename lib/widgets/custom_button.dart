import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'custom_text.dart';

class SocialMButton extends StatelessWidget {
  const SocialMButton({
    super.key,
    required this.color,
    required this.text,
    required this.icon,
    required this.fontColor,
    required this.fontFamily,
    required this.fontsize,
    this.onPress,
  });
  final Color color;
  final String text;
  final FaIconData icon;
  final Color fontColor;
  final String fontFamily;
  final int fontsize;
  final VoidCallback? onPress;

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      color: color,
      shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(20)),
      height: 50,
      onPressed: onPress,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          FaIcon(icon),

          CustomText1(text: text, fontFamily: fontFamily, color: fontColor, fontSize: fontsize),
        ],
      ),
    );
  }
}

class CustomButton1 extends StatelessWidget {
  const CustomButton1({
    super.key,
    required this.onPress,
    required this.color,
    required this.text,
    required this.fontColor,
    required this.fontFamily,
    required this.fontsize,
  });
  final VoidCallback? onPress;
  final Color color;
  final String text;
  final Color fontColor;
  final String fontFamily;
  final int fontsize;

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      color: color,
      shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(20)),
      height: 50,
      onPressed: onPress,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          CustomText1(text: text, fontFamily: fontFamily, color: fontColor, fontSize: fontsize),
        ],
      ),
    );
  }
}
