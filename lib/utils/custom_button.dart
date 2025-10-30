import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {

  String buttonText;
  VoidCallback onPressed;
  Color mColor;
  CustomButton({super.key, required this.onPressed, required this.buttonText, required this.mColor});

  @override
  Widget build(BuildContext context) {
    return MaterialButton(onPressed: onPressed, child: Text(buttonText), color: mColor,);
  }
}
