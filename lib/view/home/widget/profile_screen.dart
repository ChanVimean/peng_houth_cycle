import 'package:flutter/material.dart';
import 'package:peng_houth_cycle/view/home/widget/custom/custom_menu.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey[50],
      appBar: AppBar(
        backgroundColor: Colors.blueGrey[50],
        title: Text(
          "Profile Screen",
          style: TextStyle(fontSize: 20, color: Colors.green),
        ),
        centerTitle: true,
      ),

      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          Center(
            child: Column(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(60),
                  child: Image.network(
                    "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQVL87i1S5giCeO5ou9HG3-vTh_a_BvCLd22w&s",
                    width: 120,
                    height: 120,
                    fit: BoxFit.cover,
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  "Cristain Dasilva",
                  style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                ),
                Text("cristain999@gmail.com", style: TextStyle(fontSize: 20)),
              ],
            ),
          ),

          SizedBox(height: 30),

          // Add all menu containers here
          CustomMenu(
            icon: Icons.person,
            text: "My Profile",
            textColor: Colors.green,
            onpress: () {},
          ),
          SizedBox(height: 10),
          CustomMenu(
            icon: Icons.location_on_outlined,
            text: "My Address",
            textColor: Colors.green,
            onpress: () {},
          ),
          SizedBox(height: 10),
          CustomMenu(
            icon: Icons.shopping_bag_outlined,
            text: "My Order",
            textColor: Colors.green,
            onpress: () {},
          ),
          SizedBox(height: 10),
          CustomMenu(
            icon: Icons.credit_card_outlined,
            text: "My Cards",
            textColor: Colors.green,
            onpress: () {},
          ),
          SizedBox(height: 10),
          CustomMenu(
            icon: Icons.settings_outlined,
            text: "Settings",
            textColor: Colors.green,
            onpress: () {},
          ),
          SizedBox(height: 10),
          CustomMenu(
            icon: Icons.logout_outlined,
            text: "Logout",
            textColor: Colors.green,
            onpress: () {},
          ),
        ],
      ),
    );
  }
}
