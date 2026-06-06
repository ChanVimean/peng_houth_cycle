import 'package:flutter/material.dart';
import 'package:peng_houth_cycle/view/home/widget/auth/signup_screen.dart';
import 'package:peng_houth_cycle/view/home/widget/custom/custom_button.dart';
import 'package:peng_houth_cycle/view/home/widget/custom/custom_textfield.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey[50],

      body: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.only(bottomRight: Radius.circular(120)),
            child: Image.network(
              "https://th.bing.com/th/id/R.1a842c1f18a5094cd0d8d514001bf66d?rik=FLRLv8E5xjZWzQ&pid=ImgRaw&r=0",
              width: double.infinity,
              height: 350,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                Text(
                  "Welcome Back",
                  style: TextStyle(
                    fontSize: 30,
                    color: Colors.green,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text("Login to your account"),
                SizedBox(height: 20),
                CustomTextfield(
                  controller: emailController,
                  text: "Enter your email",
                  prefixIcon: Icons.email_outlined,
                ),
                SizedBox(height: 20),
                CustomTextfield(
                  controller: passwordController,
                  text: "Password",
                  prefixIcon: Icons.vpn_key_outlined,
                  suffixIcon: Icons.remove_red_eye_outlined,
                ),
                SizedBox(height: 20),
                Row(
                  children: [
                    IconButton(
                      onPressed: () {},
                      icon: Icon(
                        Icons.check_box_outline_blank_outlined,
                        size: 25,
                      ),
                    ),
                    Text(
                      "Remember me",
                      style: TextStyle(fontSize: 16, color: Colors.green),
                    ),
                    Spacer(),
                    TextButton(
                      onPressed: () {},
                      child: Text(
                        "Forgot password?",
                        style: TextStyle(fontSize: 16, color: Colors.green),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20),
                CustomButton(
                  onPress: () {},
                  text: "Sign In",
                  buttonColor: Colors.green,
                  textColor: Colors.white,
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Don't have an account?"),
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => SignupScreen(),
                          ),
                        );
                      },
                      child: Text(
                        "Sign up",
                        style: TextStyle(fontSize: 20, color: Colors.green),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
