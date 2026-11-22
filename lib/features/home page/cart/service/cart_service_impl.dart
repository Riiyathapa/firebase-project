import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_implementation/core/response/api_response.dart';
import 'package:firebase_implementation/features/home%20page/cart/presentation/cart_model.dart';
import 'package:firebase_implementation/features/home%20page/cart/service/cart_service.dart';
import 'package:firebase_implementation/features/home%20page/login/model/add_product_model.dart';
import 'package:firebase_implementation/utils/status_util.dart';

class CartServiceImpl implements CartService {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  // Separate cart collection for each Firebase user
  CollectionReference cartCollection(String userId) {
    return firestore.collection("Users").doc(userId).collection("Cart");
  }

  // Get cart items for the logged-in user
  @override
  Future<ApiResponse<List<CartModel>>> getCart(String userId) async {
    try {
      final user = FirebaseAuth.instance.currentUser;

      print("========== GET CART ==========");
      print("LOGGED IN EMAIL: ${user?.email}");
      print("LOGGED IN UID: ${user?.uid}");
      print("CART REQUEST UID: $userId");

      // Prevent loading another user's cart
      if (user == null || user.uid != userId) {
        return ApiResponse<List<CartModel>>(
          message: "User authentication mismatch. Please login again.",
          type: StatusUtil.failure,
          data: [],
        );
      }

      final snapshot = await cartCollection(userId).get();

      print("PRODUCTS FOUND: ${snapshot.docs.length}");

      final cartItems = snapshot.docs.map((doc) {
        return CartModel.fromJson(Map<String, dynamic>.from(doc.data() as Map));
      }).toList();

      return ApiResponse<List<CartModel>>(
        message: "Cart fetched successfully",
        type: StatusUtil.success,
        data: cartItems,
      );
    } catch (e) {
      print("GET CART ERROR: $e");

      return ApiResponse<List<CartModel>>(
        message: e.toString(),
        type: StatusUtil.failure,
        data: [],
      );
    }
  }

  // Add product to the logged-in user's cart
  @override
  Future<ApiResponse<void>> addToCart({
    required String userId,
    required AddProductModel product,
  }) async {
    try {
      final user = FirebaseAuth.instance.currentUser;

      print("========== ADD TO CART ==========");
      print("CURRENT USER EMAIL: ${user?.email}");
      print("CURRENT USER UID: ${user?.uid}");
      print("CART USER ID: $userId");

      // Verify the logged-in user
      if (user == null || user.uid != userId) {
        return ApiResponse<void>(
          message: "Please login with the correct account",
          type: StatusUtil.failure,
        );
      }

      if (product.id == null || product.id!.isEmpty) {
        return ApiResponse<void>(
          message: "Product ID is missing",
          type: StatusUtil.failure,
        );
      }

      final productId = product.id!;
      final document = cartCollection(userId).doc(productId);

      await firestore.runTransaction((transaction) async {
        final snapshot = await transaction.get(document);

        if (snapshot.exists) {
          final currentQuantity =
              (snapshot.data() as Map<String, dynamic>)["quantity"] ?? 1;

          transaction.update(document, {"quantity": currentQuantity + 1});
        } else {
          final cartItem = CartModel(
            productId: productId,
            name: product.name,
            price: product.price,
            imageUrl: product.imageUrl,
            quantity: 1,
          );

          transaction.set(document, cartItem.toJson());
        }
      });

      return ApiResponse<void>(
        message: "Added to cart successfully",
        type: StatusUtil.success,
      );
    } catch (e) {
      print("ADD TO CART ERROR: $e");

      return ApiResponse<void>(message: e.toString(), type: StatusUtil.failure);
    }
  }

  // Update product quantity
  @override
  Future<ApiResponse<void>> updateQuantity({
    required String userId,
    required String productId,
    required int quantity,
  }) async {
    try {
      final user = FirebaseAuth.instance.currentUser;

      if (user == null || user.uid != userId) {
        return ApiResponse<void>(
          message: "Please login with the correct account",
          type: StatusUtil.failure,
        );
      }

      if (quantity <= 0) {
        return removeFromCart(userId: userId, productId: productId);
      }

      await cartCollection(
        userId,
      ).doc(productId).update({"quantity": quantity});

      return ApiResponse<void>(
        message: "Quantity updated",
        type: StatusUtil.success,
      );
    } catch (e) {
      print("UPDATE QUANTITY ERROR: $e");

      return ApiResponse<void>(message: e.toString(), type: StatusUtil.failure);
    }
  }

  // Remove one product
  @override
  Future<ApiResponse<void>> removeFromCart({
    required String userId,
    required String productId,
  }) async {
    try {
      final user = FirebaseAuth.instance.currentUser;

      if (user == null || user.uid != userId) {
        return ApiResponse<void>(
          message: "Please login with the correct account",
          type: StatusUtil.failure,
        );
      }

      await cartCollection(userId).doc(productId).delete();

      return ApiResponse<void>(
        message: "Product removed from cart",
        type: StatusUtil.success,
      );
    } catch (e) {
      print("REMOVE CART ERROR: $e");

      return ApiResponse<void>(message: e.toString(), type: StatusUtil.failure);
    }
  }

  // Clear all products from the logged-in user's cart
  @override
  Future<ApiResponse<void>> clearCart(String userId) async {
    try {
      final user = FirebaseAuth.instance.currentUser;

      if (user == null || user.uid != userId) {
        return ApiResponse<void>(
          message: "Please login with the correct account",
          type: StatusUtil.failure,
        );
      }

      final snapshot = await cartCollection(userId).get();

      final batch = firestore.batch();

      for (final doc in snapshot.docs) {
        batch.delete(doc.reference);
      }

      await batch.commit();

      return ApiResponse<void>(
        message: "Cart cleared successfully",
        type: StatusUtil.success,
      );
    } catch (e) {
      print("CLEAR CART ERROR: $e");

      return ApiResponse<void>(message: e.toString(), type: StatusUtil.failure);
    }
  }
}
