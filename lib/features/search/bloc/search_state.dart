import 'package:equatable/equatable.dart';
import 'package:firebase_implementation/features/home%20page/login/model/add_product_model.dart';
import 'package:firebase_implementation/utils/status_util.dart';

class SearchState extends Equatable {
  final StatusUtil status;
  final String query;
  final List<AddProductModel> allProducts;
  final List<AddProductModel> filteredProducts;
  final String? message;

  const SearchState({
    this.status = StatusUtil.initial,
    this.query = '',
    this.allProducts = const [],
    this.filteredProducts = const [],
    this.message,
  });

  SearchState copyWith({
    StatusUtil? status,
    String? query,
    List<AddProductModel>? allProducts,
    List<AddProductModel>? filteredProducts,
    String? message,
  }) {
    return SearchState(
      status: status ?? this.status,
      query: query ?? this.query,
      allProducts: allProducts ?? this.allProducts,
      filteredProducts: filteredProducts ?? this.filteredProducts,
      message: message,
    );
  }

  @override
  List<Object?> get props => [
    status,
    query,
    allProducts,
    filteredProducts,
    message,
  ];
}
