import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controller/cart_controller.dart';
import '../../controller/productcontroller.dart';
import '../../controller/wish_controller.dart';
import '../screens/image.dart';

class MyListView extends StatelessWidget {
  MyListView({super.key});

  final cartController = Get.put(CartController());
  final wishController = Get.put(WishController());
  final currentIndex = 0.obs;

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProductController>(
      builder: (controller) {
        if (controller.products.isEmpty) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        return GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.7,
            mainAxisSpacing: 1.0,
            crossAxisSpacing: 0.5,
          ),
          itemCount: controller.products.length,
          itemBuilder: (context, index) {
            final product = controller.products[index];
            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: Material(
                borderRadius: BorderRadius.circular(6.0),
                elevation: 9.0,
                color: Colors.white,
                child: Column(
                  children: [
                    TextButton(
                      key: ValueKey(product.product_id),
                      onPressed: () {
                        // Navigate to the image view screen
                        Get.to(
                          () => ImageView(),
                          arguments: product.product_id,
                        );
                      },
                      child: Column(
                        children: [
                          Image.network(
                            'http://10.0.2.2/images/${product.product_image}',
                            height: 160,
                            errorBuilder: (context, error, stackTrace) =>
                                const Icon(Icons.broken_image, size: 100),
                          ),
                          const SizedBox(height: 2),
                          Row(
                            children: [
                              Expanded(
                                // Use Expanded to avoid overflow
                                child: Text(
                                  product.product_name.toString(),
                                  style: const TextStyle(fontSize: 14),
                                  overflow:
                                      TextOverflow.ellipsis, // Avoid overflow
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Text(
                                'Kshs. ${product.product_price.toString()}',
                                style: const TextStyle(fontSize: 16),
                              ),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              IconButton(
                                onPressed: () async {
                                  currentIndex.value =
                                      index; // Set current index
                                  await wishController.toWish(
                                    productImage: product.product_image,
                                    productName: product.product_name,
                                    productPrice: product.product_price,
                                  );
                                },
                                icon:
                                    const Icon(Icons.favorite_border_outlined),
                              ),
                              TextButton(
                                onPressed: () async {
                                  currentIndex.value =
                                      index; // Set current index
                                  await cartController.toCart(
                                    productImage: product.product_image,
                                    productName: product.product_name,
                                    productPrice: product.product_price,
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
    );
  }
}
