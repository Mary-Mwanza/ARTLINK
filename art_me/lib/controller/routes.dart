// ignore_for_file: constant_identifier_names


import 'package:art_me/view/screens/image.dart';
import 'package:art_me/view/screens/loadingpage.dart';
import 'package:art_me/view/screens/login.dart';
import 'package:art_me/view/screens/password.dart';

import 'package:art_me/view/screens/signup.dart';
import 'package:art_me/view/screens/splash.dart';

import 'package:get/get.dart';

// import '../view/screens/cartt.dart';

class Routes {
  static const LOGIN = '/login';
  static const SIGNUP = '/signup';
  static const PASSWORD = '/password';
  static const LIST = '/galleries';
  static const SPLASH = '/splash';
  static const LOAD = '/loadingpage';
  static const PAGES = '/pages';
  static const HOME = '/home';
  // static const ADD = '/add';
  // static const PRODUCT = '/product';
  static const IMAGE = '/image';

  static final routes = [
    GetPage(name: LOGIN, page: () => MyLogIn()),
    GetPage(name: SIGNUP, page: () => MySignUp()),
    GetPage(name: PASSWORD, page: () => const RecoverPassword()),
    GetPage(name: SPLASH, page: () => const SplashScreen()),
    GetPage(name: LOAD, page: () => const LoadingPage()),
    // GetPage(name: ADD, page: () => ProductAdd()),
    GetPage(name: IMAGE, page: () => ImageView()),
    // GetPage(name: PRODUCT, page: () => ProductView()),
  ];
}
