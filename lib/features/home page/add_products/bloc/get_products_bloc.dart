import 'package:firebase_implementation/features/home%20page/add_products/bloc/get_product_event.dart';
import 'package:firebase_implementation/features/home%20page/add_products/bloc/get_product_state.dart';
import 'package:firebase_implementation/features/home%20page/add_products/service/add_products_service.dart';
import 'package:firebase_implementation/utils/status_util.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class GetProductBloc extends Bloc<GetProductEvent, GetProductState> {
  final AddProductService productService;

  GetProductBloc(this.productService) : super(const GetProductState()) {
    on<GetProductsEvent>(_getProducts);
  }

  Future<void> _getProducts(
    GetProductsEvent event,
    Emitter<GetProductState> emit,
  ) async {
    emit(state.copyWith(status: StatusUtil.loading));

    final response = await productService.getProduct();

    if (response.type == StatusUtil.success) {
      emit(
        state.copyWith(
          status: StatusUtil.success,
          products: response.data ?? [],
          message: response.message,
        ),
      );
    } else {
      emit(
        state.copyWith(status: StatusUtil.failure, message: response.message),
      );
    }
  }
}
