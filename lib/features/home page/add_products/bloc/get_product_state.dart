import 'package:equatable/equatable.dart';
import 'package:firebase_implementation/features/home%20page/login/model/add_product_model.dart';
import 'package:firebase_implementation/utils/status_util.dart';

class GetProductState extends Equatable {
  final StatusUtil status;
  final String? message;
  final List<AddProductModel> products;

  const GetProductState({
    this.status = StatusUtil.initial,
    this.message,
    this.products = const [],
  });

  GetProductState copyWith({
    StatusUtil? status,
    String? message,
    List<AddProductModel>? products,
  }) {
    return GetProductState(
      status: status ?? this.status,
      message: message,
      products: products ?? this.products,
    );
  }

  @override
  List<Object?> get props => [status, message, products];
}
