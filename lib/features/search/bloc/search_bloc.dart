import 'package:firebase_implementation/features/home%20page/add_products/service/add_products_service.dart';
import 'package:firebase_implementation/features/home%20page/login/model/add_product_model.dart';
import 'package:firebase_implementation/features/search/bloc/search_event.dart';
import 'package:firebase_implementation/features/search/bloc/search_state.dart';
import 'package:firebase_implementation/utils/status_util.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SearchBloc extends Bloc<SearchEvent, SearchState> {
  final AddProductService productService;

  SearchBloc(this.productService) : super(SearchState()) {
    on<LoadSearchProductsEvent>((event, emit) async {
      emit(state.copyWith(status: StatusUtil.loading, message: null));

      final response = await productService.getProduct();

      emit(
        state.copyWith(
          status: response.type,
          message: response.message,
          allProducts: response.data ?? [],
          filteredProducts: _filter(response.data ?? [], state.query),
        ),
      );
    });

    on<SearchQueryChangedEvent>((event, emit) {
      emit(
        state.copyWith(
          query: event.query,
          filteredProducts: _filter(state.allProducts, event.query),
        ),
      );
    });
  }
  List<AddProductModel> _filter(List<AddProductModel> products, String query) {
    if (query.trim().isEmpty) return [];
    final lower = query.toLowerCase();
    return products.where((p) => p.name.toLowerCase().contains(lower)).toList();
  }
}
