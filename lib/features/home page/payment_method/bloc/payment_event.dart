abstract class PaymentEvent {}

class SelectPaymentMethodEvent extends PaymentEvent {
  final String method;

  SelectPaymentMethodEvent(this.method);
}

class PlaceOrderEvent extends PaymentEvent {
  final String userId;
  final List<Map<String, dynamic>> products;
  final double totalAmount;
  final String paymentMethod;
  final Map<String, dynamic> address;

  PlaceOrderEvent({
    required this.userId,
    required this.products,
    required this.totalAmount,
    required this.paymentMethod,
    required this.address,
  });
}

class GetOrdersEvent extends PaymentEvent {
  final String userId;

  GetOrdersEvent(this.userId);
}

class ResetPaymentStateEvent extends PaymentEvent {}