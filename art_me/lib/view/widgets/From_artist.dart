import 'package:art_me/controller/productcontroller.dart';
import 'package:art_me/view/screens/image.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controller/cart_controller.dart';

import '../../controller/wish_controller.dart';

class MyArtistList extends StatelessWidget {
  MyArtistList({super.key});

  final cart_controller = Get.put(CartController());
  final wish_controller = Get.put(WishController());
  final current_index = 0.obs;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GetBuilder<ProductController>(
        builder: (controller) {
          final artistId = Get.arguments ?? '';

          if (artistId.isEmpty) {
            return const Center(child: Text('No artist ID provided'));
          }

          final artistProducts = controller.products
              .where((product) => product.artist_id == '2')
              .toList();

          if (artistProducts.isEmpty) {
            return const Center(child: Text('No products found for this artist'));
          }

          return SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: List.generate(artistProducts.length, (index) {
                  final product = artistProducts[index];

                  return Padding(
                    padding: const EdgeInsets.all(2.0),
                    child: Material(
                      borderRadius: BorderRadius.circular(6.0),
                      elevation: 0,
                      child: TextButton(
                        onPressed: () {
                          Get.to(
                            () => ImageView(),
                            arguments: product.product_id,
                          );
                        },
                        child: Column(
                          children: [
                            Image.network(
                              'http://10.0.2.2/images/${product.product_image.toString()}',
                              height: 40,
                              width: 50,
                            ),
                            Text(
                              'Kshs.${product.product_price.toString()}',
                              style: const TextStyle(
                                fontSize: 9,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
          );
        },
      ),
    );
  }
}
