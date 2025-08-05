import 'package:art_me/controller/cart_controller2.dart';
import 'package:art_me/view/screens/notifications.dart';
import 'package:art_me/view/widgets/New.dart';
import 'package:art_me/view/widgets/Recomended.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controller/category_controller.dart';
import '../../controller/productcontroller.dart';
import '../../controller/wish_controller2.dart';
import '../widgets/Greetings.dart';
import '../widgets/bottomnavigator.dart';
import '../widgets/custom_drawer.dart';
import '../widgets/load_categories.dart';
import '../widgets/mylist.dart';

class MyHomePage extends StatelessWidget {
  MyHomePage({super.key});

  final productController = Get.put(ProductController());
  final buttonController = Get.put(CategoryController());
  final cartController2 = Get.put(CartController2());
  final wishController2 = Get.put(WishController2());
  final categoryController = Get.put(CategoryController());

  @override
  Widget build(BuildContext context) {
    productController.loadProducts();
    buttonController.loadButton();

    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.grey[200],
        appBar: AppBar(
          title: const GreetingCard(),
          backgroundColor: const Color(0xFF96979E),
          actions: [
            IconButton(
              onPressed: () async {
                await wishController2.loadWish();
                Get.to(NotificationsPage());
              },
              icon: Stack(
                children: [
                  const Icon(Icons.notifications_active_outlined),
                  if (wishController2.wishlist.isNotEmpty)
                    Positioned(
                      right: 0,
                      child: Container(
                        padding: const EdgeInsets.all(1),
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        constraints: const BoxConstraints(
                          minWidth: 14,
                          minHeight: 14,
                        ),
                        child: Text(
                          '${wishController2.wishlist.length}',
                          style: const TextStyle(
                            color: Colors.white,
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
              icon: const Icon(Icons.search),
              onPressed: () {},
            ),
          ],
        ),
        drawer: const CustomDrawer(),
        body: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Column(
            children: [
              const SizedBox(
                height: 10,
              ),
              GetBuilder<CategoryController>(
                builder: (controller) {
                  final filteredCategories =
                      controller.categories.where((category) {
                    return category.category_id != '14' &&
                        category.category_id != '15';
                  }).toList();

                  return SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Padding(
                      padding: const EdgeInsets.all(2.0),
                      child: Row(
                        children:
                            List.generate(filteredCategories.length, (index) {
                          final category = controller.categories[index];
                          return Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 4.0),
                            child: Material(
                              borderRadius: BorderRadius.circular(6.0),
                              color: Colors.grey[200],
                              child: TextButton(
                                onPressed: () {
                                  Get.to(
                                    MyCateView(),
                                    arguments: category.category_id,
                                  );
                                },
                                child: Text(
                                  category.category_name.toString(),
                                  style: const TextStyle(
                                      color: Colors.black87, fontSize: 14),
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
              // const SizedBox(
              //   height: 10,
              // ),
              // const Row(
              //   children: [
              //     Text(
              //       'New Pieces',
              //       style: TextStyle(fontSize: 14),
              //     ),
              //   ],
              // ),
              // Row(
              //   children: [
              //     MyNewList(),
              //   ],
              // ),
              // const SizedBox(height: 10),
              // const Row(
              //   children: [
              //     Text(
              //       'Antiques',
              //       style: TextStyle(fontSize: 14),
              //     ),
              //   ],
              // ),
              Row(
                children: [
                  MyRecommendList(),
                ],
              ),
              // const SizedBox(height: 10),
              MyListView(),
            ],
          ),
        ),
        bottomNavigationBar: bottombar(),
      ),
    );
  }
}
