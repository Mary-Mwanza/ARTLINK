import 'dart:convert';
import 'package:art_me/view/screens/image.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import '../../controller/cart_controller.dart';

import '../../controller/wish_controller.dart';
import '../../models/product_model.dart';
import '../widgets/bottomnavigator.dart';

class MyCateView extends StatelessWidget {
  MyCateView({super.key});
  final cartController = Get.put(CartController());
  final wishController = Get.put(WishController());
  final currentIndex = 0.obs;

  @override
  Widget build(BuildContext context) {
    final categoryId = Get.arguments;

    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.grey[200],
        appBar: AppBar(
          title: const Text('Category'),
          backgroundColor: const Color(0xFF96979E),
        ),
        body: FutureBuilder<List<Product>>(
          future: loadProducts(categoryId),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            } else if (snapshot.hasError) {
              return Center(child: Text('Error: ${snapshot.error}'));
            } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return const Center(child: Text('No products found.'));
            }

            final products = snapshot.data!;
            return GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.7,
                mainAxisSpacing: 1.0,
                crossAxisSpacing: 0.5,
              ),
              itemCount: products.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Material(
                    borderRadius: BorderRadius.circular(6.0),
                    elevation: 9.0,
                    child: Column(
                      children: [
                        TextButton(
                          onPressed: () {
                            Get.to(
                              () => ImageView(),
                              arguments: products[index].product_id,
                            );
                          },
                          child: Column(
                            children: [
                              Image.network(
                                'http://10.0.2.2/images/${products[index].product_image}',
                                height: 160,
                                errorBuilder: (context, error, stackTrace) =>
                                    const Icon(Icons.broken_image, size: 100),
                              ),
                              Text(
                                products[index].product_name.toString(),
                                style: const TextStyle(fontSize: 14),
                              ),
                              Text(
                                'Kshs.${products[index].product_price}',
                                style: const TextStyle(fontSize: 16),
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  IconButton(
                                    iconSize: 20,
                                    onPressed: () async {
                                      currentIndex.value = index;
                                      await wishController.toWish(
                                        productImage:
                                            products[index].product_image,
                                        productName:
                                            products[index].product_name,
                                        productPrice:
                                            products[index].product_price,
                                      );
                                    },
                                    icon: const Icon(
                                        Icons.favorite_border_outlined),
                                  ),
                                  OutlinedButton(
                                    onPressed: () async {
                                      currentIndex.value = index;
                                      await cartController.toCart(
                                        productImage:
                                            products[index].product_image,
                                        productName:
                                            products[index].product_name,
                                        productPrice:
                                            products[index].product_price,
                                      );
                                    },
                                    child: Obx(() {
                                      return cartController.isLoading.value &&
                                              currentIndex.value == index
                                          ? const CircularProgressIndicator
                                              .adaptive()
                                          : const Text("+");
                                    }),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          },
        ),
        bottomNavigationBar: bottombar(),
      ),
    );
  }

  Future<List<Product>> loadProducts(String categoryId) async {
    List<Product> products = [];
    try {
      print('Category ID: $categoryId'); // Debugging the category ID

      final response = await http.post(
        Uri.parse("http://10.0.2.2/registration/product.php"),
        headers: {'Content-Type': 'application/json; charset=UTF-8'},
        // Use jsonEncode to convert the map to a JSON string
        body: jsonEncode({"category_id": categoryId}),
      );

      if (response.statusCode == 200) {
        print('Response Body: ${response.body}'); // Debugging the response body

        // Check if response is HTML, which would cause a FormatException
        if (response.body.contains('<br />') ||
            response.body.contains('<html>')) {
          print('Unexpected HTML in response');
          Get.snackbar('Error', 'Invalid response from the server');
          return products; // Return an empty list in case of an error
        }

        // Try parsing the JSON response
        final dataFromJson = jsonDecode(response.body);

        if (dataFromJson is List) {
          // Convert into a list of Product model
          products =
              dataFromJson.map((product) => Product.fromJson(product)).toList();
          return products;
        } else {
          print('Unexpected JSON structure: ${response.body}');
          Get.snackbar('Error', 'Unexpected JSON structure from server');
        }
      } else {
        print(
            'Error ${response.statusCode}: ${response.body}'); // Debugging non-200 status codes
        Get.snackbar('Error', 'Server Error: ${response.statusCode}');
      }
    } catch (e) {
      // Catch and handle any exceptions, including JSON parsing issues
      print('Exception: $e');
      Get.snackbar('Error', 'An error occurred: $e');
    }

    return products; // Return an empty list in case of failure
  }
}
