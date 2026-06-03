import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      // body: RefreshIndicator(
      //   onRefresh: () async {
      //     await Future.delayed(const Duration(seconds: 2));
      //   },
      //   child: ListView(
      //     children: const [
      //       // Content go here
      //       // HomeHeader(),
      //     ],
      //   ),
      // ),
      body: Center(
        child: Text(
          'Home Screen',
          style: TextStyle(fontSize: 30, color: Colors.green),
        ),
      ),
    );
  }
}
