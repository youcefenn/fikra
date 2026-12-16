import 'package:flutter/material.dart';
import 'package:fikra/constants/MyColour.dart';

// ignore: must_be_immutable
class CustomTextField1 extends StatelessWidget {
  CustomTextField1({
    super.key,
    required this.label,
    required this.value,
    this.hintText,
    required this.controller,
    this.suffix,
    this.suffixIcon,
    this.prefixIcon,
    required this.visibility,
  });
  final String label;
  final String? value;
  final String? hintText;
  final TextEditingController controller;
  final VoidCallback? suffix;
  final IconData? suffixIcon;
  final IconData? prefixIcon;
  bool visibility = true;
  final Mycolour mycolor = Mycolour();
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 66,
      child: TextFormField(
        controller: controller,
        maxLines: 1,
        obscureText: visibility,
        decoration: InputDecoration(
          filled: true,

          fillColor: mycolor.mygrey01,
          labelText: label,
          hintText: hintText,
          prefixIcon: Icon(prefixIcon),
          suffix: IconButton(onPressed: suffix, icon: Icon(suffixIcon)),
          border: OutlineInputBorder(
            borderSide: BorderSide.none,
            borderRadius: BorderRadius.circular(20),
          ),
        ),
      ),
    );
  }
}
