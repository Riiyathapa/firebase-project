import 'package:firebase_implementation/features/home%20page/add_products/bloc/add_product_event.dart';
import 'package:firebase_implementation/features/home%20page/add_products/bloc/add_product_state.dart';
import 'package:firebase_implementation/features/home%20page/add_products/service/add_products_service.dart';
import 'package:firebase_implementation/features/home%20page/login/model/add_product_model.dart';
import 'package:firebase_implementation/utils/cloudinary_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_implementation/utils/status_util.dart';

class AddProductBloc extends Bloc<AddProductEvent, AddProductState> {
  final AddProductService addProductService;
  final CloudinaryService cloudinaryService;

  AddProductBloc(this.addProductService, this.cloudinaryService)
    : super(const AddProductState()) {
    on<PickProductImageEvent>((event, emit) {
      emit(state.copyWith(imageFile: event.imageFile));
    });

    on<AddProductButtonEvent>((event, emit) async {
      emit(state.copyWith(status: StatusUtil.loading, message: null));

      if (event.imageFile == null) {
        emit(
          state.copyWith(
            status: StatusUtil.failure,
            message: "Please select an image",
          ),
        );
        return;
      }

      final String? url = await cloudinaryService.uploadImage(event.imageFile!);

      final response = await addProductService.addProduct(
        AddProductModel(
          name: event.name.trim(),
          price: event.price.trim(),
          description: event.description.trim(),
          imageUrl: url ?? "",
          id: 'id',
        ),
      );

      emit(state.copyWith(status: response.type, message: response.message));
    });

    on<DeleteProductEvent>((event, emit) async {
      final response = await addProductService.deleteProduct(event.id);

      if (response.type == StatusUtil.success) {
        final updatedProducts = state.products
            .where((p) => p.id != event.id)
            .toList();
        emit(
          state.copyWith(products: updatedProducts, message: response.message),
        );
      } else {
        emit(state.copyWith(message: response.message));
      }
    });

    on<ResetProductFormEvent>((event, emit) {
      emit(
        state.copyWith(
          imageFile: null,
          imageUrl: null,
          status: StatusUtil.initial,
          message: null,
        ),
      );
    });
  }
}
