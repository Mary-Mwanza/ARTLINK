import 'package:art_me/controller/cart_controller2.dart';
import 'package:art_me/view/screens/image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void main() {
  runApp(PaymentApp());
}

class PaymentApp extends StatelessWidget {
  const PaymentApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Payment ',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: PaymentPage(),
    );
  }
}

class PaymentPage extends StatefulWidget {
  const PaymentPage({super.key});

  @override
  _PaymentPageState createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  String? selectedPaymentMethod = 'M-Pesa';

  // Text Editing Controllers
  final TextEditingController cardNumberController = TextEditingController();
  final TextEditingController cardHolderNameController =
      TextEditingController();
  final TextEditingController expiryDateController = TextEditingController();
  final TextEditingController cvvController = TextEditingController();

  // M-Pesa Controllers
  final TextEditingController mpesaPhoneNumberController =
      TextEditingController();
  final TextEditingController mpesaConfirmationCodeController =
      TextEditingController();

  final _formKey = GlobalKey<FormState>();

  bool isValidCardNumber(String value) {
    return value.length == 16; // Basic check for 16-digit card number
  }

  bool isValidMpesaPhoneNumber(String value) {
    return value.startsWith('07') && value.length == 10;
  }

  @override
  Widget build(BuildContext context) {
    final Amount = Get.arguments;
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
          backgroundColor: Colors.grey[400], title: const Text('Payment')),
      body: Form(
        key: _formKey,
        child: Expanded(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Material(
                  borderRadius: BorderRadius.circular(6.0),
                  color: Colors.white,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Payment Method',
                            style: TextStyle(fontSize: 18)),
                        DropdownButton<String>(
                          value: selectedPaymentMethod,
                          onChanged: (String? newValue) {
                            setState(() {
                              selectedPaymentMethod = newValue;
                            });
                          },
                          items: <String>[
                            'M-Pesa',
                            'Credit Card',
                            'PayPal',
                            'Bank Transfer',
                          ].map<DropdownMenuItem<String>>((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(value),
                            );
                          }).toList(),
                        ),
                        const SizedBox(height: 20),

                        // Credit Card Fields
                        if (selectedPaymentMethod == 'Credit Card') ...[
                          const Text('Card Details',
                              style: TextStyle(fontSize: 18)),
                          TextFormField(
                            controller: cardNumberController,
                            decoration:
                                const InputDecoration(labelText: 'Card Number'),
                            keyboardType: TextInputType.number,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter your card number';
                              } else if (!isValidCardNumber(value)) {
                                return 'Enter a valid 16-digit card number';
                              }
                              return null;
                            },
                          ),
                          TextFormField(
                            controller: cardHolderNameController,
                            decoration: const InputDecoration(
                                labelText: 'Card Holder Name'),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter the card holder name';
                              }
                              return null;
                            },
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: TextFormField(
                                  controller: expiryDateController,
                                  decoration: const InputDecoration(
                                      labelText: 'Expiry Date (MM/YY)'),
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return 'Enter expiry date';
                                    }
                                    return null;
                                  },
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: TextFormField(
                                  controller: cvvController,
                                  decoration:
                                      const InputDecoration(labelText: 'CVV'),
                                  obscureText: true,
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return 'Enter CVV';
                                    }
                                    return null;
                                  },
                                ),
                              ),
                            ],
                          ),
                        ],

                        // M-Pesa Fields
                        if (selectedPaymentMethod == 'M-Pesa') ...[
                          Material(
                            borderRadius: BorderRadius.circular(6.0),
                            color: Colors.grey[100],
                            child: TextFormField(
                              controller: mpesaPhoneNumberController,
                              decoration: const InputDecoration(
                                border: InputBorder.none,
                                enabledBorder: InputBorder.none,
                                focusedBorder: InputBorder.none,
                                labelText: '  Phone Number',
                              ),
                              keyboardType: TextInputType.phone,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter your phone number';
                                } else if (!isValidMpesaPhoneNumber(value)) {
                                  return 'Enter a valid M-Pesa number';
                                }
                                return null;
                              },
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
                GetBuilder<CartController2>(builder: (controller) {
                  print(controller.carts);
                  if (controller.carts.isEmpty) {
                    return Container(child: const Text('Your cart is empty.'));
                  }

                  return Expanded(
                    child: ListView.builder(
                      itemCount: controller.carts.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.all(2.0),
                          child: Material(
                            borderRadius: BorderRadius.circular(6.0),
                            color: Colors.white,
                            child: TextButton(
                              onPressed: () {
                                // Navigate to the image view screen
                                Get.to(
                                  () => ImageView(),
                                  arguments: controller.carts[index].product_id,
                                );
                              },
                              child: Row(
                                children: [
                                  const Row(),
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
                                              fontSize: 18),
                                        ),
                                        Text(
                                          '${controller.carts[index].product_quantity.toString()} Piece(s)',
                                          style: const TextStyle(
                                              color: Colors.black87,
                                              fontSize: 14),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  );
                })
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        elevation: 50,
        color: Colors.grey[200],
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Kshs. $Amount',
                style: const TextStyle(color: Colors.black87, fontSize: 20),
              ),
              Material(
                elevation: 4,
                color: Colors.cyan,
                borderRadius: BorderRadius.circular(6.0),
                child: TextButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      if (selectedPaymentMethod == 'Credit Card') {
                        final cardNumber = cardNumberController.text;
                        final cardHolderName = cardHolderNameController.text;
                        final expiryDate = expiryDateController.text;
                        final cvv = cvvController.text;

                        print('Processing Credit Card payment...');
                        print('Card Number: $cardNumber');
                        print('Card Holder Name: $cardHolderName');
                        print('Expiry Date: $expiryDate');
                        print('CVV: $cvv');
                      } else if (selectedPaymentMethod == 'M-Pesa') {
                        final mpesaPhoneNumber =
                            mpesaPhoneNumberController.text;
                        final mpesaConfirmationCode =
                            mpesaConfirmationCodeController.text;

                        print('Processing M-Pesa payment...');
                        print('Phone Number: $mpesaPhoneNumber');
                        print('Confirmation Code: $mpesaConfirmationCode');
                      }
                    }
                  },
                  child: const Text(
                    'Place Order',
                    style: TextStyle(color: Colors.black, fontSize: 16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
