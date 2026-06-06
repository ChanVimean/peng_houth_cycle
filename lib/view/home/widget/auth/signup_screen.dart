import 'package:flutter/material.dart';
import 'package:peng_houth_cycle/view/home/widget/auth/login_screen.dart';
import 'package:peng_houth_cycle/view/home/widget/custom/custom_button.dart';
import 'package:peng_houth_cycle/view/home/widget/custom/custom_textfield.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  TextEditingController fullnameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmpasswordController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      top: false,
      child: Scaffold(
        backgroundColor: Colors.blueGrey[50],
        // appBar: AppBar(
        //   backgroundColor: Colors.blueGrey[50],
        //   leading: IconButton(
        //     onPressed: () {
        //       Navigator.pop(context);
        //     },
        //     icon: Container(
        //       width: 50,
        //       height: 50,
        //       decoration: BoxDecoration(
        //         color: Colors.green[300],
        //         borderRadius: BorderRadius.circular(50),
        //       ),
        //       child: Icon(
        //         Icons.chevron_left_sharp,
        //         color: Colors.white,
        //         size: 30,
        //       ),
        //     ),
        //   ),
        // ),
        body: Padding(
          padding: const EdgeInsets.only(left: 12, right: 12, top: 50),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Image.network(
                  "https://topedu.vercel.app/assets/images/login1.png",
                  width: 400,
                  height: 150,
                  fit: BoxFit.contain,
                ),
              ),
              Text(
                "Let's get start",
                style: TextStyle(
                  fontSize: 25,
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text("Create an account to get all feature"),
              SizedBox(height: 20),
              CustomTextfield(
                controller: fullnameController,
                text: "Enter your fullname",
                prefixIcon: Icons.person,
              ),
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
              CustomTextfield(
                controller: confirmpasswordController,
                text: "Confirm Password",
                prefixIcon: Icons.vpn_key_outlined,
                suffixIcon: Icons.remove_red_eye_outlined,
              ),
              SizedBox(height: 20),
              CustomButton(
                onPress: () {},
                text: "Sogn Up",
                buttonColor: Colors.green,
                textColor: Colors.white,
              ),
              SizedBox(height: 20),
              Center(
                child: Text(
                  "---------------------------- Your can connect with ---------------------------",
                ),
              ),
              SizedBox(height: 20),
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(width: 2, color: Colors.green),
                ),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    fixedSize: Size(400, 60),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {},
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,

                    children: [
                      Image.network(
                        "https://static.vecteezy.com/system/resources/previews/046/861/647/non_2x/google-logo-transparent-background-free-png.png",
                        width: 100,
                        height: 50,
                        fit: BoxFit.contain,
                      ),
                      Text(
                        "Sign Up With Google",
                        style: TextStyle(
                          fontSize: 20,
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Already have an account?"),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => LoginScreen()),
                      );
                    },
                    child: Text(
                      "Sign in",
                      style: TextStyle(fontSize: 18, color: Colors.green),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
