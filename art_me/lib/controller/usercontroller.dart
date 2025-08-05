import 'package:get/get.dart';

class UserController extends GetxController {
  var isLoggedIn = false.obs;
  var username = ''.obs;

  void login(String name) {
    isLoggedIn.value = true;
    username.value = name; // Set the username after login
  }

  void logout() {
    isLoggedIn.value = false;
    username.value = ''; // Clear username on logout
  }
}
