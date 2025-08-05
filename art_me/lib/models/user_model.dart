class User {
  final String user_image;
  final String name;
  final String email;

  User({required this.user_image, required this.name, required this.email});

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      user_image: json['user_image'],
      name: json['name'],
      email: json['email'],
    );
  }
}