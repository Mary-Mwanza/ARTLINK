class Product {
  String? product_id;
  String? product_name;
  String? product_image;
  String? product_price;
  String? category_id;
  String? category_name;
  String? product_description;
  String? artist_id;
  String? artist_name;
  String? artist_image;

  Product({
    required this.product_id,
    required this.product_name,
    required this.product_image,
    required this.product_price,
    required this.category_id,
    required this.category_name,
    required this.product_description,
    required this.artist_id,
    required this.artist_name,
    required this.artist_image,
   
  });

  Product.fromJson(Map<String, dynamic> json) {
    product_id = json['product_id'];
    product_name = json['product_name'];
    product_image = json['product_image'];
    product_price = json['product_price'];
    category_id = json['category_id'];
    category_name = json['category_name'];
    product_description = json['product_description'];
    artist_id = json['artist_id'];
    artist_name = json['artist_name'];
    artist_image = json['artist_image'];
    
  }
  Map<String, dynamic> tojson() {
    return {
      'product_name': product_name,
      'product_image': product_image,
      'product_price': product_price,
      'category_id': category_id,
      'category_name': category_name,
      'category_description':product_description,
      'artist_id': artist_id,
      'artist_name': artist_name,
      'artist_image': artist_image
      
    };
  }
}
