import 'package:firebase_implementation/core/response/api_response.dart';
import 'package:firebase_implementation/features/home%20page/login/model/add_product_model.dart';

abstract class AddProductService {
  Future<ApiResponse<void>> addProduct(AddProductModel request);
  Future<ApiResponse<List<AddProductModel>>> getProduct();
  Future<ApiResponse<dynamic>> deleteProduct(String id);
  Future<ApiResponse<void>> updateProduct(String id, AddProductModel request);
}
