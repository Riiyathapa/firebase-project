import 'package:firebase_implementation/utils/status_util.dart';

class PaymentState {
  final String selectedMethod;
  final String? orderId;
  final List<Map<String, dynamic>> orders;
  final StatusUtil status;
  final String? message;

  const PaymentState({
    this.selectedMethod = "Khalti",
    this.orderId,
    this.orders = const [],
    this.status = StatusUtil.success,
    this.message,
  });

  PaymentState copyWith({
    String? selectedMethod,
    String? orderId,
    List<Map<String, dynamic>>? orders,
    StatusUtil? status,
    String? message,
  }) {
    return PaymentState(
      selectedMethod: selectedMethod ?? this.selectedMethod,
      orderId: orderId ?? this.orderId,
      orders: orders ?? this.orders,
      status: status ?? this.status,
      message: message,
    );
  }
}
