import 'package:firebase_implementation/core/response/api_response.dart';

abstract class PaymentService {
  Future<ApiResponse<String>> createOrder({
    required String userId,
    required List<Map<String, dynamic>> products,
    required double totalAmount,
    required String paymentMethod,
    required Map<String, dynamic> address,
  });

  Future<ApiResponse<dynamic>> getOrders(String userId);
}