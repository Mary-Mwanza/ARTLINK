import 'dart:convert';
import 'package:art_me/controller/cart_controller2.dart';
import 'package:art_me/controller/wish_controller2.dart';
import 'package:art_me/view/widgets/From_artist.dart';
import 'package:art_me/view/widgets/Recomended.dart';
import 'package:art_me/view/widgets/cart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controller/cart_controller.dart';
import '../../controller/wish_controller.dart';
import '../../models/product_model.dart';
import 'package:http/http.dart' as http;

class ImageView extends StatelessWidget {
  ImageView({super.key});
  final cartController = Get.put(CartController());
  final wishController = Get.put(WishController());
  final cartController2 = Get.put(CartController2());
  final wishController2 = Get.put(WishController2());
  final currentIndex = 0.obs;

  @override
  Widget build(BuildContext context) {
    final productId = Get.arguments as String;
    return SafeArea(
        child: Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: Text('Product'),
        backgroundColor: Colors.grey[400],
        actions: [
          IconButton(
            onPressed: () async {
              await cartController2.loadCart();
              Get.to(const MyCartView());
            },
            icon: Stack(
              children: [
                const Icon(Icons.shopping_cart_outlined),
                if (cartController2.carts.isNotEmpty)
                  Positioned(
                    right: 0,
                    child: Container(
                      padding: const EdgeInsets.all(1),
                      decoration: BoxDecoration(
                        color: Colors.cyan,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      constraints: const BoxConstraints(
                        minWidth: 14,
                        minHeight: 14,
                      ),
                      child: Text(
                        '${cartController2.carts.length}',
                        style: const TextStyle(
                          color: Colors.black,
                          fontSize: 10,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: FutureBuilder<Product?>(
          future: loadProductById(productId), // Load product based on ID
          builder: (controller, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            } else if (snapshot.hasError) {
              return Center(child: Text('Error: ${snapshot.error}'));
            } else if (snapshot.hasData) {
              final product = snapshot.data!;
              return Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      margin: const EdgeInsets.symmetric(vertical: 8.0),
                      child: Material(
                        borderRadius: BorderRadius.circular(9.0),
                        elevation: 4,
                        child: Image.network(
                          'http://10.0.2.2/images/${product.product_image}',
                          height: 250,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    Row(
                      children: [
                        Container(
                          margin: const EdgeInsets.symmetric(vertical: 8.0),
                          child: Column(
                            children: [
                              Text(
                                product.product_name.toString(),
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(
                                height: 10,
                              ),
                              Text(
                                'Kshs.${product.product_price}',
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.green,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(
                          width: 180,
                        ),
                        Container(
                          margin: const EdgeInsets.symmetric(vertical: 8.0),
                          child: Column(
                            children: [
                              CircleAvatar(
                                radius: 25,
                                backgroundColor: Colors.grey[200],
                                child: ClipOval(
                                  child: Image.network(
                                    'http://10.0.2.2/images/${product.artist_image}',
                                    fit: BoxFit.cover,
                                    width: 80,
                                    height: 80,
                                  ),
                                ),
                              ),
                              Text(
                                '${product.artist_name}',
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    Container(
                      margin: const EdgeInsets.symmetric(vertical: 8.0),
                      child: Text(
                        product.product_description.toString(),
                        style: const TextStyle(
                          fontSize: 14,
                          color: Color.fromARGB(255, 8, 8, 8),
                        ),
                      ),
                    ),
                    const Row(
                      children: [
                        Text(
                          'More from this Artist',
                          style: TextStyle(fontSize: 14),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        MyArtistList(),
                      ],
                    ),
                    const Row(
                      children: [
                        Text(
                          'More Like This',
                          style: TextStyle(fontSize: 14),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        MyRecommendList(),
                      ],
                    ),
                  ],
                ),
              );
            } else {
              return const Center(child: Text('No product found.'));
            }
          },
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        color: Colors.white12,
        child: Container(
          padding:
              const EdgeInsets.all(10.0), // Adds some padding for better UX
          child: FutureBuilder<Product?>(
            future: loadProductById(productId), // Load product based on ID
            builder: (controller, snapshot) {
              // Check for connection state
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              } else if (snapshot.hasError) {
                return Center(child: Text('Error: ${snapshot.error}'));
              } else if (snapshot.hasData) {
                final product = snapshot.data!;
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    TextButton(
                      onPressed: () async {
                        currentIndex.value =
                            0; // Assuming single product, index is 0
                        await wishController.toWish(
                          productImage: product.product_image,
                          productName: product.product_name,
                          productPrice: product.product_price,
                        );
                      },
                      child: const Text(
                        'Add To WishList',
                      ),
                    ),
                    TextButton(
                      onPressed: () async {
                        currentIndex.value =
                            1; // Assuming single product, index is 1
                        await cartController.toCart(
                          
                          productImage: product.product_image,
                          productName: product.product_name,
                          productPrice: product.product_price,
                        );
                      },
                      child: Obx(() {
                        return cartController.isLoading.value &&
                                currentIndex.value == 1
                            ? const CircularProgressIndicator.adaptive()
                            : const Text('Add To Cart');
                      }),
                    ),
                  ],
                );
              }

              return const SizedBox();
            },
          ),
        ),
      ),
    ));
  }
}

Future<Product?> loadProductById(String productId) async {
  try {
    final response = await http.post(
      Uri.parse("http://10.0.2.2/registration/product.php"),
      body: {"product_id": productId},
    );

    if (response.statusCode == 200) {
      final dataFromJson = jsonDecode(response.body) as List;
      if (dataFromJson.isNotEmpty) {
        return Product.fromJson(dataFromJson[0]);
      } else {
        Get.snackbar('Error', 'No product found with that ID.');
      }
    } else {
      Get.snackbar('Error', 'Failed to load product: ${response.body}');
    }
  } catch (e) {
    Get.snackbar('Error', 'Exception: ${e.toString()}');
  }
  return null;
}
