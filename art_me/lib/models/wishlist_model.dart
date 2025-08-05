class Wish {
  String? wish_id;
  String? product_name;
  String? product_image;
  String? product_price;

  Wish({
    required this.wish_id,
    required this.product_name,
    required this.product_image,
    required this.product_price,
  });

  Wish.fromJson(Map<String, dynamic> json) {
    wish_id = json['wish_id'];
    product_name = json['product_name'];
    product_image = json['product_image'];
    product_price = json['product_price'];
  }
}
