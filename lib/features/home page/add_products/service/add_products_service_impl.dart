import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_implementation/core/network/network_service.dart';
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

  @override
  Future<ApiResponse<List<AddProductModel>>> getProduct() async {
     try {
      final snapshot = await FirebaseFirestore.instance
          .collection("Products")
          .get();

      final products = snapshot.docs.map((doc) {
        return AddProductModel.fromJson(doc.data(),doc.id);
      }).toList();

      return ApiResponse<List<AddProductModel>>(
        message: "Products fetched successfully",
        type: StatusUtil.success,
        data: products,
      );
    } catch (e) {
      return ApiResponse<List<AddProductModel>>(
        message: e.toString(),
        type: StatusUtil.failure,
        data: [],
      );
    }
  }

   @override
  Future<ApiResponse<dynamic>> deleteProduct(String id) async {
    try {
      final isConnected = await NetworkService.isConnected();
      if (!isConnected) {
        return ApiResponse(
          message: "No Internet Connection",
          type: StatusUtil.noInternet,
        );
      }

      await FirebaseFirestore.instance.collection("Products").doc(id).delete();

      return ApiResponse(message: "Product deleted", type: StatusUtil.success);
    } catch (e) {
      return ApiResponse(message: e.toString(), type: StatusUtil.failure);
    }
  }

  @override
Future<ApiResponse<void>> updateProduct(
  String id,
  AddProductModel request,
) async {
  try {
    final isConnected = await NetworkService.isConnected();

    if (!isConnected) {
      return ApiResponse<void>(
        message: "No Internet Connection",
        type: StatusUtil.noInternet,
      );
    }

    await FirebaseFirestore.instance
        .collection("Products")
        .doc(id)
        .update(request.toJson());

    return ApiResponse<void>(
      message: "Product updated successfully",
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