import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_implementation/core/response/api_response.dart';
import 'package:firebase_implementation/features/home%20page/payment_method/service/payment_service.dart';
import 'package:firebase_implementation/utils/status_util.dart';

class PaymentServiceImpl implements PaymentService {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  @override
  Future<ApiResponse<String>> createOrder({
    required String userId,
    required List<Map<String, dynamic>> products,
    required double totalAmount,
    required String paymentMethod,
    required Map<String, dynamic> address,
  }) async {
    try {
      final order = {
        "userId": userId,
        "products": products,
        "totalAmount": totalAmount,
        "paymentMethod": paymentMethod,
        "address": address,
        "paymentStatus": paymentMethod == "Cash on Delivery"
            ? "PENDING"
            : "NOT PAID",
        "orderStatus": "PLACED",
        "createdAt": FieldValue.serverTimestamp(),
      };

      final document = await firestore.collection("Orders").add(order);

      return ApiResponse<String>(
        message: "Order placed successfully",
        type: StatusUtil.success,
        data: document.id,
      );
    } catch (e) {
      return ApiResponse<String>(
        message: e.toString(),
        type: StatusUtil.failure,
      );
    }
  }

  @override
  Future<ApiResponse<dynamic>> getOrders(String userId) async {
    try {
      final snapshot = await firestore
          .collection("Orders")
          .where("userId", isEqualTo: userId)
          .get();

      final orders = snapshot.docs.map((doc) {
        return {
          ...doc.data(),
          "id": doc.id,
        };
      }).toList();

      return ApiResponse<dynamic>(
        message: "Orders fetched successfully",
        type: StatusUtil.success,
        data: orders,
      );
    } catch (e) {
      return ApiResponse<dynamic>(
        message: e.toString(),
        type: StatusUtil.failure,
        data: [],
      );
    }
  }
}