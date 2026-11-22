import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_implementation/features/home%20page/cart/bloc/cart_bloc.dart';
import 'package:firebase_implementation/features/home%20page/cart/bloc/cart_event.dart';
import 'package:firebase_implementation/features/home%20page/payment_method/bloc/payment_bloc.dart';
import 'package:firebase_implementation/features/home%20page/payment_method/bloc/payment_event.dart';
import 'package:firebase_implementation/features/home%20page/payment_method/bloc/payment_state.dart';
import 'package:firebase_implementation/routes/routes.dart';
import 'package:firebase_implementation/utils/status_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PaymentPage extends StatelessWidget {
  final Map<String, dynamic> address;
  final List<Map<String, dynamic>> products;
  final double totalAmount;

  const PaymentPage({
    super.key,
    required this.address,
    required this.products,
    required this.totalAmount,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Payment"),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: BlocConsumer<PaymentBloc, PaymentState>(
        listener: (context, state) {
          if (state.status == StatusUtil.failure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message ?? "Something went wrong")),
            );
          }

          if (state.status == StatusUtil.success && state.orderId != null) {
            final method = state.selectedMethod;

            if (method == "Cash on Delivery") {
              context.read<CartBloc>().add(ClearCartEvent());
            }

            showDialog(
              context: context,
              barrierDismissible: false,
              builder: (dialogContext) => AlertDialog(
                icon: const Icon(
                  Icons.check_circle,
                  color: Colors.green,
                  size: 55,
                ),
                title: const Text("Order Saved Successfully"),
                content: Text(
                  method == "Cash on Delivery"
                      ? "Your order has been placed. You can pay when it is delivered."
                      : "Your order request has been saved, but your $method payment is NOT completed. Secure payment integration is still required.",
                ),
                actions: [
                  TextButton(
                    onPressed: () {
                      Navigator.pop(dialogContext);

                      context.read<CartBloc>().add(ClearCartEvent());

                      Navigator.pushNamedAndRemoveUntil(
                        context,
                        Routes.buttonNavigationRoutes,
                        (route) => false,
                        arguments: 3,
                      );
                    },
                    child: const Text("Continue"),
                  ),
                ],
              ),
            );
          }
        },
        builder: (context, state) {
          return Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Choose Payment Method",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 18),

                      paymentOption(
                        context: context,
                        state: state,
                        name: "Khalti",
                        color: const Color(0xff5C2D91),
                        image: "assets/images/khalti.jpg",
                      ),

                      paymentOption(
                        context: context,
                        state: state,
                        name: "eSewa",
                        color: const Color(0xff60BB46),
                        image: "assets/images/esewa.png",
                      ),

                      paymentOption(
                        context: context,
                        state: state,
                        name: "Cash on Delivery",
                        color: const Color(0xffD18B25),
                      ),

                      const SizedBox(height: 25),

                      const Text(
                        "Delivery Address",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),

                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(15),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade50,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              address["name"] ?? "",
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 5),
                            Text(address["phone"] ?? ""),
                            Text(address["street"] ?? ""),
                            Text(address["city"] ?? ""),
                          ],
                        ),
                      ),

                      const SizedBox(height: 25),

                      const Text(
                        "Order Summary",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),

                      ...products.map((product) {
                        final price =
                            double.tryParse(product["price"].toString()) ?? 0;
                        final quantity = product["quantity"] as int? ?? 1;

                        return Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  "${product["name"]} x $quantity",
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              Text(
                                "\$${(price * quantity).toStringAsFixed(2)}",
                              ),
                            ],
                          ),
                        );
                      }),

                      const Divider(height: 25),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            "Total Amount",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                          Text(
                            "\$${totalAmount.toStringAsFixed(2)}",
                            style: const TextStyle(
                              color: Colors.red,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(20),
                child: SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed: state.status == StatusUtil.loading
                        ? null
                        : () {
                            final user = FirebaseAuth.instance.currentUser;

                            if (user == null) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text("Please login first"),
                                ),
                              );
                              return;
                            }

                            context.read<PaymentBloc>().add(
                              PlaceOrderEvent(
                                userId: user.uid,
                                products: products,
                                totalAmount: totalAmount,
                                paymentMethod: state.selectedMethod,
                                address: address,
                              ),
                            );
                          },
                    child: state.status == StatusUtil.loading
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text(
                            "Place Order",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget paymentOption({
    required BuildContext context,
    required PaymentState state,
    required String name,
    required Color color,
    String? image,
  }) {
    final selected = state.selectedMethod == name;

    return GestureDetector(
      onTap: () {
        context.read<PaymentBloc>().add(SelectPaymentMethodEvent(name));
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: selected ? color.withOpacity(0.08) : Colors.white,
          border: Border.all(
            color: selected ? color : Colors.grey.shade300,
            width: selected ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            if (image != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: Image.asset(
                  image,
                  width: 55,
                  height: 38,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    return Icon(
                      Icons.account_balance_wallet,
                      color: color,
                      size: 35,
                    );
                  },
                ),
              )
            else
              Icon(Icons.payments_outlined, color: color, size: 35),

            const SizedBox(width: 15),

            Expanded(
              child: Text(
                name,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 15,
                ),
              ),
            ),

            Icon(
              selected ? Icons.radio_button_checked : Icons.radio_button_off,
              color: selected ? color : Colors.grey,
            ),
          ],
        ),
      ),
    );
  }
}
