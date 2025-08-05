class DetailModel {
  String? id;
  String? artist_name;
  String? artist_image;
  String? artist_tel;

  DetailModel(
      {required this.id,
      required this.artist_name,
      required this.artist_image,
      required this.artist_tel});

  DetailModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    artist_name = json['artist_name'];
    artist_image = json['artist_image'];
    artist_tel = json['artist_tel'];
  }
  // Map<String, dynamic> tojson() {
  //   return {
  //     'id': category_id,
  //     'category_name': category_name,
  //   };
  // }
}
