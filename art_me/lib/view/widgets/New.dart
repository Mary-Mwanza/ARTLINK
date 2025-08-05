import 'package:art_me/controller/productcontroller.dart';
import 'package:art_me/view/screens/image.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controller/cart_controller.dart';

import '../../controller/wish_controller.dart';

class MyNewList extends StatelessWidget {
  MyNewList({super.key});

  final cart_controller = Get.put(CartController());
  final wish_controller = Get.put(WishController());

  @override
  Widget build(BuildContext context) {
    final productController = Get.find<ProductController>();

    return Obx(() {
      final productsInCategory15 = productController.products
          .where((product) => product.category_id == '13')
          .toList();

      return Expanded(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: List.generate(productsInCategory15.length, (index) {
              final product = productsInCategory15[index];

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
                          'Ksh ${product.product_price}',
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
    });
  }
}
