import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class NotiController extends GetxController {
  final isViewed = false.obs;
  final message = RxnString();
  Future<dynamic> toWish(
      {
      required notification_type,
      required message,
      required Time}) async {
    const url = 'http://10.0.2.2/registration/to_wishlist.php';
    final parameters = {
      "product_name": notification_type,
      "product_price": message,
      "product_image": Time,
      "submit": ""
    };
    try {
      isViewed.value = true;
      final response = await http.post(Uri.parse(url), body: parameters);
      if (response.statusCode == 200) {
        isViewed.value = false;
        if (response.body == '0 results') {
          message.value = 'User Not Found';
          return;
        } else {
          message.value = 'Successfully added $notification_type to WishList';
        }
      } else {
        isViewed.value = false;
        message.value = 'Error accessing the API: ${response.statusCode}';
      }
    } catch (e) {
      isViewed.value = false;
      message.value = 'Error accessing the API: ${e.toString().split(":")[0]}';
    } finally {
      print(message.value);
    }
  }
}
