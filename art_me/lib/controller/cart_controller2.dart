import 'dart:convert';

import 'package:art_me/models/cart_model.dart';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class CartController2 extends GetxController {
  final carts = <Cart>[].obs;

  void removeFromCart(int index) {
    carts.removeAt(index);
    update(); // Update the UI
  }

  Future loadCart() async {
    try {
      final response = await http.post(
        Uri.parse("http://10.0.2.2/registration/cart.php"),
        headers: {'Content-Type': 'application/json; charset=UTF-8'},
      );

      if (response.statusCode == 200) {
        final dataFromJson = jsonDecode(response.body) as List;
        //convert into a list of product model
        carts.value =
            dataFromJson.map((carts) => Cart.fromJson(carts)).toList();
        update();
        return carts;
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
    return carts;
  }
}
