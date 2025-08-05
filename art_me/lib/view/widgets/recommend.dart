import 'package:art_me/controller/productcontroller.dart';
import 'package:art_me/view/screens/image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:math';
import '../../controller/cart_controller.dart';
import '../../controller/wish_controller.dart';

class MyRecommendList1 extends StatelessWidget {
  MyRecommendList1({super.key});

  final cart_controller = Get.put(CartController());
  final wish_controller = Get.put(WishController());
  final Random _random = Random();

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GetBuilder<ProductController>(
        builder: (controller) {
          final uniqueCategoryIds = controller.products
              .map((product) => product.category_id)
              .toSet()
              .toList();
          uniqueCategoryIds.shuffle(_random);
          final selectedCategories = uniqueCategoryIds.take(1).toList();

          final productsInSelectedCategories = controller.products
              .where(
                  (product) => selectedCategories.contains(product.category_id))
              .toList();

          return Padding(
            padding: const EdgeInsets.all(10.0),
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.75,
                crossAxisSpacing: 8.0,
                mainAxisSpacing: 8.0,
              ),
              itemCount: productsInSelectedCategories.length,
              itemBuilder: (context, index) {
                final product = productsInSelectedCategories[index];

                return GestureDetector(
                  onTap: () {
                    Get.to(
                      () => ImageView(),
                      arguments: product.product_id,
                    );
                  },
                  child: Material(
                    elevation: 2,
                    borderRadius: BorderRadius.circular(6.0),
                    color: Colors.grey[200],
                    child: Column(
                      children: [
                        Image.network(
                          'http://10.0.2.2/images/${product.product_image.toString()}',
                          height: 200,
                          width: double.infinity,
                          fit: BoxFit
                              .cover, // Makes sure the image covers the whole width
                          errorBuilder: (context, error, stackTrace) {
                            return const Icon(Icons.error, size: 100);
                          },
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            'Kshs.${product.product_price.toString()}',
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
