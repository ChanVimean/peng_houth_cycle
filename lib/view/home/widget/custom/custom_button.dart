import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final VoidCallback onPress;
  final String text;
  final Color buttonColor;
  final Color textColor;
  final double height;
  final double width;
  final double borderRadius;
  final double fontSize;

  CustomButton({
    super.key,
    required this.onPress,
    required this.text,
    required this.buttonColor,
    required this.textColor,
    this.width = 400,
    this.height = 60,
    this.borderRadius = 12,
    this.fontSize = 20,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        fixedSize: Size(width, height),
        backgroundColor: buttonColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius),
        ),
      ),
      onPressed: onPress,
      child: Text(text, style: TextStyle(fontSize: 25, color: textColor)),
    );
  }
}
