import 'package:art_me/view/widgets/cart.dart';
import 'package:art_me/view/widgets/category.dart';
import 'package:art_me/view/widgets/wish.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controller/cart_controller2.dart';
import '../../controller/category_controller.dart';
import '../../controller/wish_controller2.dart';

import '../screens/home.dart';

class bottombar extends StatelessWidget {
  final cartController2 = Get.put(CartController2());
  final wishController2 = Get.put(WishController2());
  final categoryController = Get.put(CategoryController());

  bottombar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
        padding: const EdgeInsets.symmetric(horizontal: 1.0),
        child: BottomAppBar(
            elevation: 50,
            color: Colors.grey[400],
            shape: const CircularNotchedRectangle(),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                IconButton(
                  icon: const Icon(Icons.home_outlined),
                  onPressed: () {
                    Get.to(MyHomePage());
                  },
                ),
                IconButton(
                  icon: const Icon(Icons.widgets_outlined),
                  onPressed: () async {
                    await categoryController.loadButton();
                    Get.to(const MyCategoryView());
                  },
                ),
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
                IconButton(
                  onPressed: () async {
                    await wishController2.loadWish();
                    Get.to(MyWishView());
                  },
                  icon: Stack(
                    children: [
                      const Icon(Icons.favorite),
                      if (wishController2.wishlist.isNotEmpty)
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
                              '${wishController2.wishlist.length}',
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
                IconButton(
                  icon: const Icon(Icons.person),
                  onPressed: () async {},
                ),
              ],
            )));
  }
}
