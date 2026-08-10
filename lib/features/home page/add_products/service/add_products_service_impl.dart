import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_implementation/core/response/api_response.dart';
import 'package:firebase_implementation/features/home%20page/add_products/service/add_products_service.dart';
import 'package:firebase_implementation/features/home%20page/login/model/add_product_model.dart';
import 'package:firebase_implementation/utils/status_util.dart';

class AddProductServiceImpl implements AddProductService {
  @override
  Future<ApiResponse<void>> addProduct(
    AddProductModel request,
  ) async {
    try {
      await FirebaseFirestore.instance
          .collection("Products")
          .add(
            request.toJson(),
          );

      return ApiResponse<void>(
        message: "Product Added Successfully",
        type: StatusUtil.success,
      );
    } catch (e) {
      return ApiResponse<void>(
        message: e.toString(),
        type: StatusUtil.failure,
      );
    }
  }
}