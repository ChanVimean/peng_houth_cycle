import 'package:flutter/material.dart';
import 'package:peng_houth_cycle/core/app.dart';
import 'package:peng_houth_cycle/view/home/widget/auth/login_screen.dart';
import 'package:peng_houth_cycle/view/home/widget/map_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      //home: App(),
      home: App(),
    );
  }
}
