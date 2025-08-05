// ignore_for_file: must_be_immutable

import 'package:art_me/controller/client_controller.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controller/routes.dart';

class MySignUp extends StatelessWidget {
  bool value1 = false;
  final controller = Get.put(ClientController());

  MySignUp({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.grey[200],
        appBar: AppBar(
            backgroundColor: Colors.grey[400], title: const Text("SIGN UP")),
        body: Center(
            child: Container(
                child: SafeArea(
          child: ListView(
            children: <Widget>[
              Container(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: const Text(
                  'Hi! Sign Up to Continue ;)',
                  style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.black54),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 10), // Space between text fields
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextField(
                  controller: controller.name, // Assign controller for password

                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    hintText: "UserName",
                    filled: true,
                    fillColor: Colors.white,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextField(
                  controller: controller.email,
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    hintText: "email@domain.com",
                    filled: true,
                    fillColor: Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: 10), // Space between text fields
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextField(
                  controller:
                      controller.password, // Assign controller for password
                  obscureText: true,
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    hintText: "..........",
                    filled: true,
                    fillColor: Colors.white,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "By Clicking Sign Up You Agree with the",
                      style: TextStyle(fontSize: 12, color: Colors.black),
                    ),
                    TextButton(
                      onPressed: () {},
                      child: const Text(
                        'Terms & Conditions.',
                        style: TextStyle(fontSize: 13, color: Colors.blue),
                      ),
                    )
                  ],
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Material(
                    elevation: 4,
                    color: Colors.grey[600],
                    borderRadius: BorderRadius.circular(10),
                    child: ElevatedButton(
                      onPressed: () {
                        // Trim the input fields
                        final name = controller.name.text.trim();
                        final email = controller.email.text.trim();
                        final password = controller.password.text.trim();

                        final RegExp emailRegExp = RegExp(
                          r'^[^@]+@[^@]+\.[^@]+',
                        );

                        if (name.isEmpty || email.isEmpty) {
                          Get.snackbar("Error", "Name and email are required.");
                        } else if (!emailRegExp.hasMatch(email)) {
                          Get.snackbar(
                              "Error", "Please enter a valid email address.");
                        } else {
                          controller.createClient(
                            name: name,
                            email: email,
                            password: password,
                          );
                          Get.toNamed(Routes.LOGIN);
                        }
                      },
                      style: ElevatedButton.styleFrom(
                          elevation: 0,
                          backgroundColor: Colors.transparent,
                          shadowColor: Colors.transparent),
                      child: const Text(
                        'Sign Up',
                        style: TextStyle(fontSize: 18, color: Colors.white),
                      ),
                    )),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Registered Already?",
                    style: TextStyle(fontSize: 12, color: Colors.black),
                  ),
                  TextButton(
                    onPressed: () {
                      Get.toNamed(Routes.LOGIN);
                    },
                    child: const Text(
                      'Log In',
                      style: TextStyle(fontSize: 13, color: Colors.blue),
                    ),
                  )
                ],
              ),
              const Text(
                'or continue with',
                style: TextStyle(color: Colors.grey),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Container(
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
                      elevation: 0,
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
              ),
            ],
          ),
        ))));
  }

  void setState(Null Function() param0) {}
}
