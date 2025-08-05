class Cart {
  String? notification_id;
  String? notification_type;
  String? message;
  String? Time;
 
  Cart(
      {required this.notification_id,
      required this.notification_type,
      required this.message,
      required this.Time});

  Cart.fromJson(Map<String, dynamic> json) {
    notification_id = json['product_id'];
    notification_type = json['product_name'];
    message = json['message'];
    Time = json['Time'];
  }
}
