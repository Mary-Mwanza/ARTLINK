import 'package:art_me/view/widgets/recommend.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controller/wish_controller.dart';
import '../../controller/wish_controller2.dart';

class MyWishView extends StatelessWidget {
  MyWishView({super.key});
  final wish_controller = Get.put(WishController());
  final current_index = 0.obs;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: const Color(0xFF96979E),
          title: const Text('Favorites'),
        ),
        body: Column(
          children: [
            Expanded(child: GetBuilder<WishController2>(builder: (controller) {
              print(controller.wishlist);
              return ListView.builder(
                  itemCount: controller.wishlist.length,
                  itemBuilder: (context, index) {
                    return Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Material(
                            borderRadius: BorderRadius.circular(6.0),
                            color: Colors.grey[100],
                            elevation: 4,
                            child: Row(
                              children: [
                                Image.network(
                                  'http://10.0.2.2/images/${controller.wishlist[index].product_image.toString()}',
                                  height: 100,
                                  width: 130,
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(
                                      left: 20.0, top: 5.0),
                                  child: Column(
                                    children: [
                                      Text(
                                          controller.wishlist[index].product_name.toString(),
                                          style: const TextStyle(
                                            fontSize: 16,
                                          )),
                                      Text(
                                          'Kshs.${controller.wishlist[index].product_price.toString()}',
                                          style: const TextStyle(
                                            fontSize: 18,
                                          )),
                                      Row(
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.all(10.0),
                                            child: TextButton(
                                              onPressed: () async {
                                                current_index.value = index;
                                                await wish_controller.toWish(
                                                  productImage: controller
                                                      .wishlist[index]
                                                      .product_image
                                                      .toString(),
                                                  productName: controller
                                                      .wishlist[index]
                                                      .product_name
                                                      .toString(),
                                                  productPrice: controller
                                                      .wishlist[index]
                                                      .product_price
                                                      .toString(),
                                                );
                                              },
                                              child: Obx(
                                                (() => wish_controller
                                                            .isLoading.value &&
                                                        current_index.value ==
                                                            index
                                                    ? const CircularProgressIndicator
                                                        .adaptive()
                                                    : const Text("To Cart")),
                                              ),
                                            ),
                                          ),
                                          TextButton(
                                            onPressed: () {
                                              controller
                                                  .removeFromWishlist(index);
                                            },
                                            child: const Text("Delete"),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            )));
                  });
            })),
            const Row(
              children: [
                Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Text(
                    'We think you will like these pieces',
                    style: TextStyle(fontSize: 14),
                  ),
                ),
              ],
            ),
            MyRecommendList1(),
          ],
        ),
      ),
    );
  }
}
