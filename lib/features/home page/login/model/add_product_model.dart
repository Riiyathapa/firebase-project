class AddProductModel {
  String? productName;
  String? price;
  String? description;
  String? imageUrl;

  AddProductModel({
    this.productName,
    this.price,
    this.description,
    this.imageUrl,
  });

  factory AddProductModel.fromJson(
    Map<String, dynamic> json,
  ) {
    return AddProductModel(
      productName: json['productName'],
      price: json['price'],
      description: json['description'],
      imageUrl: json['imageUrl'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'productName': productName,
      'price': price,
      'description': description,
      'imageUrl': imageUrl,
    };
  }
}