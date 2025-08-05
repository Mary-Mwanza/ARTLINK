// import 'dart:convert';]

import 'package:art_me/controller/logincontroller.dart';

import 'package:art_me/view/screens/home.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controller/routes.dart';

class MyLogIn extends StatelessWidget {
  final controller = Get.put(LoginController());

  MyLogIn({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      body: Center(
        child: Container(
          padding: const EdgeInsets.all(16.0),
          child: ListView(
            children: <Widget>[
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: const Text(
                  'Welcome Back!',
                  style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.black54),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 10),
              Material(
                borderRadius: BorderRadius.circular(10),
                child: TextField(
                  controller: controller.userName,
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    hintText: "User Name",
                    filled: true,
                    fillColor: Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: 20), // Space between text fields
              Material(
                borderRadius: BorderRadius.circular(10),
                child: TextField(
                  controller:
                      controller.password, // Assign controller foEr password
                  obscureText: true,
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    hintText: "Enter Password",
                    filled: true,
                    fillColor: Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              TextButton(
                onPressed: () async {},
                child: const Text(
                  'Forgot Password?',
                  style: TextStyle(color: Colors.blue),
                ),
              ),
              const SizedBox(height: 10),
              Material(
                elevation: 4,
                color: Colors.grey[600],
                borderRadius: BorderRadius.circular(10),
                child: ElevatedButton(
                  onPressed: () async {
                    String name = controller.userName.text;
                    String password = controller.password.text;

                    if (name.isEmpty || password.isEmpty) {
                      Get.snackbar(
                          'Error', 'Please enter both email and password.');
                    } else {
                      bool loginSuccessful = await controller.loginClient(
                        name: name,
                        password: password,
                      );

                      if (loginSuccessful) {
                        Get.to(MyHomePage());
                      }
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    elevation: 4,
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                  ),
                  child: const Text(
                    'Log In',
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
                ),
              ),
              const SizedBox(height: 20), // Space before registration row
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Not Registered?",
                    style: TextStyle(fontSize: 13, color: Colors.black87),
                  ),
                  TextButton(
                    onPressed: () {
                      Get.toNamed(Routes.SIGNUP);
                    },
                    child: const Text(
                      'Sign Up.',
                      style: TextStyle(fontSize: 17, color: Colors.blue),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10), // Space before social login
              const Text(
                'or continue with',
                style: TextStyle(color: Colors.grey),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10), // Space before Google button
              Container(
                height: 50,
                padding: const EdgeInsets.symmetric(horizontal: 10),
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.white,
                ),
                child: ElevatedButton(
                  onPressed: () async {
                    // Handle Google login
                  },
                  style: ElevatedButton.styleFrom(
                    elevation: 4,
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        'assets/icons/google_icon.png',
                        height: 24,
                      ),
                      const Text(
                        'Google',
                        style: TextStyle(fontSize: 18, color: Colors.black),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 10), // Space before terms and privacy
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "By clicking continue, you agree to our",
                    style: TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                  TextButton(
                    onPressed: () {
                      // Handle terms of service
                    },
                    child: const Text(
                      'Terms of Service.',
                      style: TextStyle(fontSize: 13, color: Colors.blue),
                    ),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "and",
                    style: TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                  TextButton(
                    onPressed: () {
                      // Handle privacy policy
                    },
                    child: const Text(
                      'Privacy Policy.',
                      style: TextStyle(fontSize: 13, color: Colors.blue),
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
