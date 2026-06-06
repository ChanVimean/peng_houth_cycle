import 'package:flutter/material.dart';

class CustomTextfield extends StatelessWidget {
  String text;
  TextEditingController controller;
  IconData prefixIcon;
  IconData? suffixIcon;

  CustomTextfield({
    super.key,
    required this.controller,
    required this.text,
    required this.prefixIcon,
    this.suffixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 65,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        //border: Border.all(width: 1, color: Colors.green),
      ),
      child: Center(
        child: TextField(
          controller: controller,
          decoration: InputDecoration(
            prefixIcon: Icon(prefixIcon, size: 25, color: Colors.green),
            suffixIcon: Icon(suffixIcon, size: 25, color: Colors.green),

            //hintText: "Enter your email",
            labelText: text,
            labelStyle: TextStyle(
              fontSize: 18,
              color: Colors.green,
              fontWeight: FontWeight.w600,
            ),
            border: OutlineInputBorder(borderSide: BorderSide.none),
            // border: OutlineInputBorder(
            //   borderRadius: BorderRadius.all(Radius.circular(20)),
            // ),
          ),
        ),
      ),
    );
  }
}
