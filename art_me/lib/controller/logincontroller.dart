import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert'; // Import for JSON handling

class LoginController extends GetxController {
  final userName = TextEditingController();
  final password = TextEditingController();

  Future<bool> loginClient({
    required String name,
    required String password,
  }) async {
    try {
      final response = await http.post(
        Uri.parse("http://10.0.2.2/registration/login.php"),
        body: {
          'name': name,
          'password': password,
        },
      );

      if (response.statusCode == 200) {
        // Print the server response for debugging
        print('Response: ${response.body}');
        final Map<String, dynamic> jsonResponse = json.decode(response.body);

        if (jsonResponse['success']) {
          Get.snackbar('Success', jsonResponse['message']);
          return true;
        } else {
          Get.snackbar('Error', jsonResponse['message']);
          return false;
        }
      } else {
        Get.snackbar('Error', 'Server error. Please try again later.');
        return false;
      }
    } catch (e) {
      print('Error: $e');
      Get.snackbar('Error', 'An unexpected error occurred.');
      return false;
    }
  }
}
