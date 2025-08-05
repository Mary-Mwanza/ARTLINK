// ignore_for_file: avoid_print

import 'dart:convert';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import '../models/wishlist_model.dart';

class WishController2 extends GetxController {
  final wishlist = <Wish>[].obs;

  void removeFromWishlist(int index) {
    wishlist.removeAt(index);
    update(); // Update the UI
  }

  Future loadWish() async {
    try {
      final response = await http.post(
        Uri.parse("http://10.0.2.2/registration/wishlist.php"),
        headers: {'Content-Type': 'application/json; charset=UTF-8'},
      );

      if (response.statusCode == 200) {
        final dataFromJson = jsonDecode(response.body) as List;
        //convert into a list of product model
        wishlist.value =
            dataFromJson.map((wishlist) => Wish.fromJson(wishlist)).toList();
        update();
        return wishlist;
      } else {
        print(response.statusCode);
        Get.snackbar('Error', response.body);
        print('asdf ${response.body}');
      }
    } catch (e) {
      print(e);
      print(e);
      Get.snackbar('Error', e.toString());
    }
    return wishlist;
  }
}
