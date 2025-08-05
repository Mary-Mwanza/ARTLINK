import 'package:art_me/controller/productcontroller.dart';
import 'package:art_me/view/screens/image.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:math';
import '../../controller/cart_controller.dart';

import '../../controller/wish_controller.dart';

class MyRecommendList extends StatelessWidget {
  MyRecommendList({super.key});

  final cart_controller = Get.put(CartController());
  final wish_controller = Get.put(WishController());
  final current_index = 0.obs;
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

          return SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children:
                    List.generate(productsInSelectedCategories.length, (index) {
                  final product = productsInSelectedCategories[index];

                  return Padding(
                    padding: const EdgeInsets.all(2.0),
                    child: Material(
                      borderRadius: BorderRadius.circular(6.0),
                      elevation: 0,
                      child: TextButton(
                        key: ValueKey(product.product_id),
                        onPressed: () {
                          Get.to(
                            () => ImageView(),
                            arguments: product.product_id,
                          );
                        },
                        child: Column(
                          children: [
                            Image.network(
                              'http://10.0.2.2/images/${product.product_image}',
                              height: 40,
                              width: 50,
                            ),
                            Text(
                              'Kshs.${product.product_price}',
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
