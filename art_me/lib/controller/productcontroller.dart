import 'dart:convert';
import 'package:art_me/models/product_model.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class ProductController extends GetxController {
  List<Product> products = [];
  List<String> categories = [];

  // Load categories by artist ID
  Future<List<String>> loadCategoriesByArtist(String artistId) async {
    try {
      final response = await http.post(
        Uri.parse("http://10.0.2.2/registration/load_categories.php"),
        headers: {'Content-Type': 'application/json; charset=UTF-8'},
        body: jsonEncode({'artist_id': artistId}),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body) as List;
        categories = data.map((category) => category['category_name'] as String).toList();
        return categories;
      } else {
        Get.snackbar('Error', response.body);
      }
    } catch (e) {
      Get.snackbar('Error', e.toString());
    }
    return [];
  }

  // Load all products
  Future<List<Product>> loadProducts() async {
    try {
      final response = await http.post(
        Uri.parse("http://10.0.2.2/registration/product.php"),
        headers: {'Content-Type': 'application/json; charset=UTF-8'},
      );

      if (response.statusCode == 200) {
        final dataFromJson = jsonDecode(response.body) as List;
        products = dataFromJson.map((product) => Product.fromJson(product)).toList();
        return products;
      } else {
        Get.snackbar('Error', response.body);
      }
    } catch (e) {
      Get.snackbar('Error', e.toString());
    }
    return []; // Return an empty list in case of failure
  }
}
