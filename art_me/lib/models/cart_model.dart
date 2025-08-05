class Cart {
  String? cart_id;
  String? product_id;
  String? product_name;

  String? product_image;

  String? product_price;
  String? product_quantity;

  Cart(
      {required this.cart_id,
      required this.product_id,
      required this.product_name,
      required this.product_image,
      required this.product_price,
      required this.product_quantity});

  Cart.fromJson(Map<String, dynamic> json) {
    cart_id = json['cart_id'];
    product_id = json['product_id'];
    product_name = json['product_name'];
    product_image = json['product_image'];
    product_price = json['product_price'];
    product_quantity = json['product_quantity'];
  }
}
