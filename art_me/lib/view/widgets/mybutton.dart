import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controller/category_controller.dart';

class Mybutton extends StatelessWidget {
  const Mybutton({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CategoryController>(
      builder: (controller) {
        return SizedBox(
          height: 60,
          child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: controller.categories.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: OutlinedButton(
                      onPressed: () {},
                      child: Text(controller.categories[index].category_name
                          .toString())),
                );
              }),
        );
      },
    );
  }
}
