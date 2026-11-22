import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_implementation/features/home%20page/cart/bloc/cart_event.dart';
import 'package:firebase_implementation/features/home%20page/cart/bloc/cart_state.dart';
import 'package:firebase_implementation/features/home%20page/cart/service/cart_service.dart';
import 'package:firebase_implementation/utils/status_util.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  final CartService cartService;

  CartBloc(this.cartService) : super(const CartState()) {
    on<LoadCartEvent>((event, emit) async {
      await _loadCart(emit);
    });

    on<AddToCartEvent>((event, emit) async {
      final user = FirebaseAuth.instance.currentUser;

      if (user == null) {
        emit(state.copyWith(
          status: StatusUtil.failure,
          message: "Please login first",
        ));
        return;
      }

      emit(state.copyWith(status: StatusUtil.loading, message: null));

      final response = await cartService.addToCart(
        userId: user.uid,
        product: event.product,
      );

      if (response.type == StatusUtil.success) {
        final cartResponse = await cartService.getCart(user.uid);

        emit(state.copyWith(
          cartItems: cartResponse.data ?? [],
          status: cartResponse.type,
          message: response.message,
        ));
      } else {
        emit(state.copyWith(
          status: response.type,
          message: response.message,
        ));
      }
    });

    on<UpdateCartQuantityEvent>((event, emit) async {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) return;

      final response = await cartService.updateQuantity(
        userId: user.uid,
        productId: event.productId,
        quantity: event.quantity,
      );

      if (response.type == StatusUtil.success) {
        final cartResponse = await cartService.getCart(user.uid);

        emit(state.copyWith(
          cartItems: cartResponse.data ?? [],
          status: StatusUtil.success,
          message: response.message,
        ));
      } else {
        emit(state.copyWith(
          status: response.type,
          message: response.message,
        ));
      }
    });

    on<RemoveFromCartEvent>((event, emit) async {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) return;

      final response = await cartService.removeFromCart(
        userId: user.uid,
        productId: event.productId,
      );

      if (response.type == StatusUtil.success) {
        final cartResponse = await cartService.getCart(user.uid);

        emit(state.copyWith(
          cartItems: cartResponse.data ?? [],
          status: StatusUtil.success,
          message: response.message,
        ));
      } else {
        emit(state.copyWith(
          status: response.type,
          message: response.message,
        ));
      }
    });

    on<ClearCartEvent>((event, emit) async {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) return;

      emit(state.copyWith(status: StatusUtil.loading, message: null));

      final response = await cartService.clearCart(user.uid);

      if (response.type == StatusUtil.success) {
        emit(state.copyWith(
          cartItems: [],
          status: StatusUtil.success,
          message: response.message,
        ));
      } else {
        emit(state.copyWith(
          status: response.type,
          message: response.message,
        ));
      }
    });
  }

  Future<void> _loadCart(Emitter<CartState> emit) async {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      emit(state.copyWith(
        cartItems: [],
        status: StatusUtil.failure,
        message: "Please login to view your cart",
      ));
      return;
    }

    emit(state.copyWith(status: StatusUtil.loading, message: null));

    final response = await cartService.getCart(user.uid);

    emit(state.copyWith(
      cartItems: response.data ?? [],
      status: response.type,
      message: response.message,
    ));
  }
}