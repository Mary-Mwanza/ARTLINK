import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class ProductController2 extends GetxController {
  final isLoading = false.obs;
  final message = RxnString();
  Future<dynamic> addProduct(
      {required productPrice,
      required productName,
      required productImage,
      required productDecription,
      required productCategory,
      required artist_id}) async {
    const url = 'http://10.0.2.2/registration/to_cart.php';
    final params = {
      "product_name": productName,
      "product_price": productPrice,
      "product_image": productImage,
      "product_description": productDecription,
      "product_category": productCategory,
      "artist_id": artist_id,
      "submit": ""
    };
    try {
      isLoading.value = true;
      final response = await http.post(Uri.parse(url), body: params);
      if (response.statusCode == 200) {
        isLoading.value = false;
        if (response.body == '0 results') {
          message.value = 'User Not Found';
          return;
        } else {
          message.value = 'Successfully added $productName to cart';
        }
      } else {
        isLoading.value = false;
        message.value = 'Error accessing the API: ${response.statusCode}';
      }
    } catch (e) {
      isLoading.value = false;
      message.value = 'Error accessing the API: ${e.toString().split(":")[0]}';
    } finally {
      print(message.value);
    }
  }
}
