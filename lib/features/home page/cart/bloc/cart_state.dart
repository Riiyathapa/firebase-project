import 'package:firebase_implementation/features/home%20page/cart/presentation/cart_model.dart';
import 'package:firebase_implementation/utils/status_util.dart';

class CartState {
  final List<CartModel> cartItems;
  final StatusUtil status;
  final String? message;

  const CartState({
    this.cartItems = const [],
    this.status = StatusUtil.loading,
    this.message,
  });

  double get totalAmount {
    return cartItems.fold(
      0,
      (total, item) => total + item.itemTotal,
    );
  }

  int get totalItems {
    return cartItems.fold(
      0,
      (total, item) => total + item.quantity,
    );
  }

  CartState copyWith({
    List<CartModel>? cartItems,
    StatusUtil? status,
    String? message,
  }) {
    return CartState(
      cartItems: cartItems ?? this.cartItems,
      status: status ?? this.status,
      message: message,
    );
  }
}