class AddProductModel {
  final String name;
  final String price;
  final String description;
  final String imageUrl;
  final String? id;

  AddProductModel({
    required this.name,
    required this.price,
    required this.description,
    required this.imageUrl,
    required this.id,
  });

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "name": name,
      "price": price,
      "description": description,
      "imageUrl": imageUrl,
    };
  }

  factory AddProductModel.fromJson(Map<String, dynamic> json, String id) {
    return AddProductModel(
      name: json["name"] ?? "",
      price: json["price"] ?? "",
      description: json["description"] ?? "",
      imageUrl: json["imageUrl"] ?? "",
      id: id,
    );
  }
}
