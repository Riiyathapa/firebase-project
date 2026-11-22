import 'package:firebase_implementation/features/home%20page/login/model/add_product_model.dart';

abstract class CartEvent {}

class LoadCartEvent extends CartEvent {}

class AddToCartEvent extends CartEvent {
  final AddProductModel product;

  AddToCartEvent(this.product);
}

class UpdateCartQuantityEvent extends CartEvent {
  final String productId;
  final int quantity;

  UpdateCartQuantityEvent({
    required this.productId,
    required this.quantity,
  });
}

class RemoveFromCartEvent extends CartEvent {
  final String productId;

  RemoveFromCartEvent(this.productId);
}

class ClearCartEvent extends CartEvent {}