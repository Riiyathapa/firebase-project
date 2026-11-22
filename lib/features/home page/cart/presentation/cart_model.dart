class CartModel {
  final String productId;
  final String name;
  final String price;
  final String imageUrl;
  final int quantity;

  CartModel({
    required this.productId,
    required this.name,
    required this.price,
    required this.imageUrl,
    required this.quantity,
  });

  double get itemTotal {
    return (double.tryParse(price) ?? 0) * quantity;
  }

  Map<String, dynamic> toJson() {
    return {
      "productId": productId,
      "name": name,
      "price": price,
      "imageUrl": imageUrl,
      "quantity": quantity,
    };
  }

  factory CartModel.fromJson(Map<String, dynamic> json) {
    return CartModel(
      productId: json["productId"] ?? "",
      name: json["name"] ?? "",
      price: json["price"]?.toString() ?? "0",
      imageUrl: json["imageUrl"] ?? "",
      quantity: json["quantity"] ?? 1,
    );
  }

  CartModel copyWith({int? quantity}) {
    return CartModel(
      productId: productId,
      name: name,
      price: price,
      imageUrl: imageUrl,
      quantity: quantity ?? this.quantity,
    );
  }
}