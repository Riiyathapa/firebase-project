import 'package:firebase_implementation/features/home%20page/payment_method/bloc/payment_event.dart';
import 'package:firebase_implementation/features/home%20page/payment_method/bloc/payment_state.dart';
import 'package:firebase_implementation/features/home%20page/payment_method/service/payment_service.dart';
import 'package:firebase_implementation/utils/status_util.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PaymentBloc extends Bloc<PaymentEvent, PaymentState> {
  final PaymentService paymentService;

  PaymentBloc(this.paymentService) : super(const PaymentState()) {
    on<SelectPaymentMethodEvent>((event, emit) {
      emit(state.copyWith(
        selectedMethod: event.method,
        message: null,
      ));
    });

    on<PlaceOrderEvent>((event, emit) async {
      emit(state.copyWith(
        status: StatusUtil.loading,
        message: null,
      ));

      final response = await paymentService.createOrder(
        userId: event.userId,
        products: event.products,
        totalAmount: event.totalAmount,
        paymentMethod: event.paymentMethod,
        address: event.address,
      );

      if (response.type == StatusUtil.success) {
        emit(state.copyWith(
          status: StatusUtil.success,
          orderId: response.data,
          message: response.message,
        ));
      } else {
        emit(state.copyWith(
          status: response.type,
          message: response.message,
        ));
      }
    });

    on<GetOrdersEvent>((event, emit) async {
      emit(state.copyWith(
        status: StatusUtil.loading,
        message: null,
      ));

      final response = await paymentService.getOrders(event.userId);

      if (response.type == StatusUtil.success) {
        final orders = (response.data as List)
            .map((order) => Map<String, dynamic>.from(order))
            .toList();

        emit(state.copyWith(
          status: StatusUtil.success,
          orders: orders,
          message: response.message,
        ));
      } else {
        emit(state.copyWith(
          status: response.type,
          message: response.message,
        ));
      }
    });

    on<ResetPaymentStateEvent>((event, emit) {
      emit(const PaymentState());
    });
  }
}
