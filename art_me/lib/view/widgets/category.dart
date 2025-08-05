// import 'dart:convert';
// import 'package:art_me/view/screens/image.dart';
import 'package:art_me/view/widgets/load_categories.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
// import 'package:http/http.dart' as http;

// import '../../controller/cart_controller.dart';
import '../../controller/category_controller.dart';
// import '../../controller/wish_controller.dart';
// import '../../models/product_model.dart';
import '../widgets/bottomnavigator.dart';

class MyCategoryView extends StatelessWidget {
  const MyCategoryView({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.grey[200],
        appBar: AppBar(
          title: const Text('Categories'),
          backgroundColor: const Color(0xFF96979E),
        ),
        body: Row(
          // Using Row for side-by-side layout
          children: [
            Expanded(
              child: GetBuilder<CategoryController>(
                builder: (controller) {
                  // Filter categories to exclude specific IDs
                  final filteredCategories =
                      controller.categories.where((category) {
                    return category.category_id != '14' &&
                        category.category_id != '15';
                  }).toList();

                  return GridView.builder(
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      childAspectRatio: 1.0,
                      mainAxisSpacing: 1.0,
                      crossAxisSpacing: 0.5,
                    ),
                    itemCount: filteredCategories.length,
                    itemBuilder: (context, index) {
                      final category = filteredCategories[index];
                      return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Material(
                          borderRadius: BorderRadius.circular(6.0),
                          elevation: 5.0,
                          child: Column(
                            children: [
                              TextButton(
                                onPressed: () {
                                  Get.to(
                                    MyCateView(),
                                    arguments: category.category_id,
                                  );
                                },
                                child: Column(
                                  children: [
                                    Image.network(
                                      'http://10.0.2.2/images/${category.category_image}',
                                      height: 60,
                                    ),
                                    Text(
                                      category.category_name.toString(),
                                      style: const TextStyle(fontSize: 14),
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
              ),
            ),
          ],
        ),
        bottomNavigationBar: bottombar(),
      ),
    );
  }
}

