import 'package:flutter/material.dart';

class HomeGridContent extends StatelessWidget {
  const HomeGridContent({super.key});

  // Logic

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        'Grid Content',
        style: TextStyle(fontSize: 30, color: Colors.green),
      ),
    );
  }
}
