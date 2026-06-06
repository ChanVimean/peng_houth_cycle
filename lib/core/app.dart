import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:peng_houth_cycle/view/home/home_screen.dart';
import 'package:peng_houth_cycle/view/home/widget/auth/login_screen.dart';
import 'package:peng_houth_cycle/view/home/widget/auth/signup_screen.dart';
import 'package:peng_houth_cycle/view/home/widget/favourite_screen.dart';
import 'package:peng_houth_cycle/view/home/widget/home_grid_content.dart';
import 'package:peng_houth_cycle/view/home/widget/map_screen.dart';
import 'package:peng_houth_cycle/view/home/widget/profile_screen.dart';

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  final screens = [
    //HomeGridContent(),
    LoginScreen(),
    MapScreen(),
    //FavouriteScreen(),
    SignupScreen(),
    ProfileScreen(),
  ];
  int index = 1;

  @override
  Widget build(BuildContext context) {
    final items = [
      Icon(Icons.home, size: 30),
      Icon(Icons.location_city, size: 30),
      Icon(Icons.favorite, size: 30),
      Icon(Icons.person, size: 30),
    ];

    return SafeArea(
      top: false,
      bottom: false,
      child: Scaffold(
        //backgroundColor: Colors.green,
        // appBar: AppBar(
        //   backgroundColor: Colors.green,
        //   title: Text("Core App"),
        //   centerTitle: true,
        // ),
        extendBody: true,
        body: screens[index],

        bottomNavigationBar: Theme(
          data: Theme.of(
            context,
          ).copyWith(iconTheme: IconThemeData(color: Colors.white)),
          child: CurvedNavigationBar(
            index: index,
            items: items,
            color: Colors.green,
            buttonBackgroundColor: Colors.green,
            backgroundColor: Colors.transparent,
            animationDuration: Duration(milliseconds: 300),
            onTap: (index) => setState(() {
              this.index = index;
            }),
          ),
        ),
      ),
    );
  }
}
