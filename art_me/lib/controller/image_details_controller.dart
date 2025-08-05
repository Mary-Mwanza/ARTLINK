import 'dart:convert';

import 'package:art_me/models/image_detail_model.dart';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class DetailsController extends GetxController {
  List<DetailModel> details = [];

  Future<List<DetailModel>> loadProducts() async {
    try {
      final response = await http.post(
        Uri.parse("http://10.0.2.2/registration/artist.php"),
        headers: {'Content-Type': 'application/json; charset=UTF-8'},
      );

      if (response.statusCode == 200) {
        final dataFromJson = jsonDecode(response.body) as List;
        //convert into a list of product model
        details =
            dataFromJson.map((product) => DetailModel.fromJson(product)).toList();
        update();
        return details;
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
    return details;
  }
}
