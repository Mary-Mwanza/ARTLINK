import 'package:art_me/controller/cart_controller2.dart';
// import 'package:art_me/view/screens/image.dart';
import 'package:art_me/view/screens/pay.dart';

import 'package:art_me/view/widgets/recommend.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MyCartView extends StatelessWidget {
  const MyCartView({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.grey[200],
        appBar: AppBar(
          backgroundColor: Colors.grey[400],
          title: const Text('My Cart'),
        ),
        body: Column(
          children: [
            Expanded(
              child: GetBuilder<CartController2>(builder: (controller) {
                print(controller.carts);
                if (controller.carts.isEmpty) {
                  return Container(child: const Text('Your cart is empty.'));
                }

                return Column(
                  children: [
                    Expanded(
                      child: ListView.builder(
                        itemCount: controller.carts.length,
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: const EdgeInsets.all(10.0),
                            child: Material(
                              borderRadius: BorderRadius.circular(6.0),
                              color: Colors.white,
                              child: Row(
                                children: [
                                  Image.network(
                                    'http://10.0.2.2/images/${controller.carts[index].product_image.toString()}',
                                    height: 100,
                                    width: 130,
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) {
                                      return const Icon(Icons.error, size: 100);
                                    },
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(left: 20.0),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          controller.carts[index].product_name
                                              .toString(),
                                          style: const TextStyle(
                                              color: Colors.black87,
                                              fontSize: 16),
                                        ),
                                        Text(
                                          'Kshs.${controller.carts[index].product_price.toString()}',
                                          style: const TextStyle(
                                              color: Colors.black87,
                                              fontSize: 17),
                                        ),
                                        Row(
                                          children: [
                                            Text(
                                              '${controller.carts[index].product_quantity.toString()} Piece(s)',
                                              style: const TextStyle(
                                                  color: Colors.black87,
                                                  fontSize: 14),
                                            ),
                                            const SizedBox(
                                              width: 70,
                                            ),
                                            TextButton(
                                              onPressed: () {
                                                controller
                                                    .removeFromCart(index);
                                              },
                                              child: const Text(
                                                "Delete",
                                                style: TextStyle(
                                                    color: Colors.black87,
                                                    fontSize: 14),
                                              ),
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
                      ),
                    ),
                    MyRecommendList1(),
                  ],
                );
              }),
            ),
          ],
        ),
        bottomNavigationBar: BottomAppBar(
          elevation: 50,
          color: Colors.grey[200],
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: GetBuilder<CartController2>(builder: (controller) {
              double totalAmount = controller.carts.fold(0.0, (total, cart) {
                double price =
                    double.tryParse(cart.product_price.toString()) ?? 0.0;
                int quantity =
                    int.tryParse(cart.product_quantity.toString()) ?? 0;
                return total + (price * quantity);
              });

              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Kshs. ${totalAmount.toStringAsFixed(2)}',
                    style: const TextStyle(color: Colors.black87, fontSize: 20),
                  ),
                  Material(
                    elevation: 4,
                    color: Colors.cyan,
                    borderRadius: BorderRadius.circular(6.0),
                    child: TextButton(
                      onPressed: () async {
                        Get.to(
                          PaymentPage(),
                          arguments: totalAmount,
                        );
                      },
                      child: const Text(
                        ' Check Out ',
                        style:
                            TextStyle(color: Colors.black, fontSize: 18),
                      ),
                    ),
                  ),
                ],
              );
            }),
          ),
        ),
      ),
    );
  }
}
