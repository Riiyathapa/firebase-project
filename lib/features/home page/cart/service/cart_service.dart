import 'package:firebase_implementation/core/response/api_response.dart';
import 'package:firebase_implementation/features/home%20page/cart/presentation/cart_model.dart';
import 'package:firebase_implementation/features/home%20page/login/model/add_product_model.dart';

abstract class CartService {
  Future<ApiResponse<List<CartModel>>> getCart(String userId);

  Future<ApiResponse<void>> addToCart({
    required String userId,
    required AddProductModel product,
  });

  Future<ApiResponse<void>> updateQuantity({
    required String userId,
    required String productId,
    required int quantity,
  });

  Future<ApiResponse<void>> removeFromCart({
    required String userId,
    required String productId,
  });

  Future<ApiResponse<void>> clearCart(String userId);
}