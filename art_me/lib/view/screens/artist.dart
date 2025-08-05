import 'dart:convert';
import 'package:art_me/controller/cart_controller2.dart';
import 'package:art_me/controller/wish_controller2.dart';
// import 'package:art_me/view/screens/add.dart';
import 'package:art_me/view/screens/add_product.dart';
import 'package:art_me/view/screens/notifications.dart';
// import 'package:art_me/view/widgets/From_artist.dart';
// import 'package:art_me/view/widgets/Recomended.dart';
// import 'package:art_me/view/widgets/cart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controller/cart_controller.dart';
import '../../controller/wish_controller.dart';
import '../../models/product_model.dart';
import 'package:http/http.dart' as http;

class ProductView extends StatelessWidget {
  ProductView({super.key});
  final cartController = Get.put(CartController());
  final wishController = Get.put(WishController());
  final cartController2 = Get.put(CartController2());
  final wishController2 = Get.put(WishController2());
  final currentIndex = 0.obs;

  // Artist ID is hardcoded for now
  final String artistId = '2';

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.grey[200],
        appBar: AppBar(
          title: const Text('My Gallery'),
          backgroundColor: Colors.grey[400],
          actions: [
            IconButton(
              onPressed: () async {
                await cartController2.loadCart();
                Get.to(NotificationsPage());
              },
              icon: Stack(
                children: [
                  const Icon(Icons.notifications_active_outlined),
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
          child: FutureBuilder<List<Product>>(
            future: loadAllProductsByArtistId(
                artistId), // Load all products by artist ID
            builder: (controller, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              } else if (snapshot.hasError) {
                return Center(child: Text('Error: ${snapshot.error}'));
              } else if (snapshot.hasData) {
                final products = snapshot.data!;
                if (products.isEmpty) {
                  return const Center(child: Text('No products found.'));
                }

                final artistName = products.first.artist_name;
                final artistImage = products.first.artist_image;

                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Display artist details
                      Container(
                        margin: const EdgeInsets.symmetric(vertical: 8.0),
                        child: Row(
                          children: [
                            CircleAvatar(
                              radius: 25,
                              backgroundColor: Colors.grey[200],
                              child: ClipOval(
                                child: Image.network(
                                  'http://10.0.2.2/images/$artistImage',
                                  fit: BoxFit.cover,
                                  width: 80,
                                  height: 80,
                                ),
                              ),
                            ),
                            const SizedBox(
                              width: 5,
                            ),
                            Text(
                              artistName ?? 'Unknown Artist',
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Display all products by the artist in a GridView
                      const SizedBox(height: 10),
                      Container(
                        padding: const EdgeInsets.all(8.0),
                        child: const Text(
                          'Current Pieces:',
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                      ),
                      GridView.builder(
                        shrinkWrap:
                            true, // To prevent GridView from expanding infinitely
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2, // Number of columns
                          childAspectRatio: 0.85,
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 10,
                        ),
                        itemCount: products.length,
                        itemBuilder: (context, index) {
                          final product = products[index];
                          return Material(
                            color: Colors.white,
                            elevation: 4,
                            borderRadius: BorderRadius.circular(6.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Image.network(
                                  'http://10.0.2.2/images/${product.product_image}',
                                  height: 150,
                                  width: double.infinity,
                                  fit: BoxFit.cover,
                                ),
                                const SizedBox(height: 8),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8.0),
                                  child: Text(
                                    product.product_name ?? 'Unknown Product',
                                    style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8.0),
                                  child: Text(
                                    'Ksh. ${product.product_price.toString()}',
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: Colors.grey,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                );
              } else {
                return const Center(child: Text('No products found.'));
              }
            },
          ),
        ),

        // Adding the BottomAppBar
        bottomNavigationBar: BottomAppBar(
          color: Colors.white12,
          child: Container(
            padding: const EdgeInsets.all(10.0),
            child: FutureBuilder<Product?>(
              future:
                  loadArtistById(artistId), // Load product based on artist ID
              builder: (controller, snapshot) {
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
                        onPressed: () {
                          // Handle message action
                        },
                        child: const Text('Message'),
                      ),
                      TextButton(
                        onPressed: () {
                          Get.to(() => ProductAdd(),
                              arguments: product.artist_id);
                        },
                        child: const Text('Add more Pieces'),
                      ),
                    ],
                  );
                }
                return const SizedBox();
              },
            ),
          ),
        ),
      ),
    );
  }
}

Future<List<Product>> loadAllProductsByArtistId(String artistId) async {
  try {
    final response = await http.post(
      Uri.parse("http://10.0.2.2/registration/product.php"),
      body: {"artist_id": artistId}, // Sending artist_id to filter products
    );

    if (response.statusCode == 200) {
      final dataFromJson = jsonDecode(response.body) as List;
      return dataFromJson.map((json) => Product.fromJson(json)).toList();
    } else {
      Get.snackbar('Error', 'Failed to load products: ${response.body}');
    }
  } catch (e) {
    Get.snackbar('Error', 'Exception: ${e.toString()}');
  }
  return [];
}

Future<Product?> loadArtistById(String artistId) async {
  try {
    final response = await http.post(
      Uri.parse("http://10.0.2.2/registration/product.php"),
      body: {"artist_id": artistId}, // Sending artist_id to filter products
    );

    if (response.statusCode == 200) {
      final dataFromJson = jsonDecode(response.body) as List;
      if (dataFromJson.isNotEmpty) {
        return Product.fromJson(dataFromJson[0]);
      } else {
        Get.snackbar('Error', 'No products found for this artist.');
      }
    } else {
      Get.snackbar('Error', 'Failed to load products: ${response.body}');
    }
  } catch (e) {
    Get.snackbar('Error', 'Exception: ${e.toString()}');
  }
  return null;
}
