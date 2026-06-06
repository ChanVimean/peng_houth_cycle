import 'package:flutter/material.dart';

class CustomMenu extends StatelessWidget {
  final double width;
  final double height;
  final IconData? icon;
  final String text;
  final Color? textColor;
  final Color? backgroundColor;
  final VoidCallback? onpress;
  CustomMenu({
    super.key,
    this.width = 400,
    this.height = 60,
    this.icon,
    required this.text,
    this.textColor,
    this.backgroundColor,
    required this.onpress,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(width: 1, color: Colors.green),
      ),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          fixedSize: Size(width, height),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        onPressed: onpress,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Icon(icon, size: 35, color: Colors.green),
            SizedBox(width: 20),
            Text(
              text,
              style: TextStyle(
                fontSize: 20,
                color: textColor,
                fontWeight: FontWeight.bold,
              ),
            ),
            Spacer(),
            Icon(Icons.chevron_right, size: 35, color: Colors.green),
          ],
        ),
      ),
    );
  }
}
