import 'package:firebase_implementation/core/network/dio_http.dart';
import 'package:firebase_implementation/core/response/api_response.dart';
import 'package:firebase_implementation/features/home%20page/login/model/logbook_model.dart';
import 'package:firebase_implementation/features/home%20page/login/model/logbook_request_model.dart';
import 'package:firebase_implementation/features/home%20page/login/model/logbook_response_model.dart';
import 'package:firebase_implementation/features/home%20page/login/service/logbook_service.dart';
import 'package:firebase_implementation/utils/api_const.dart';
import 'package:firebase_implementation/utils/status_util.dart';

class LogbookServiceImpl implements LogbookService {
  final DioHttp dioHttp;
  LogbookServiceImpl(this.dioHttp);

  @override
  Future<ApiResponse<LogbookResponseModel>> createlogbooks(
    LogbookRequestModel request,
  ) async {
    ApiResponse response = await dioHttp.post(
      url: Api.logbook,
      data: request.toJson(),
    );

    if (response.type != StatusUtil.success) {
      return ApiResponse<LogbookResponseModel>(
        success: response.success,
        message: response.message,
        type: response.type,
      );
    }

    final createResponse = LogbookResponseModel.fromJson({
      "status": 200,
      "message": response.message,
      "data": response.data,
    });

    return ApiResponse<LogbookResponseModel>(
      success: response.success,
      message: response.message,
      type: response.type,
      data: createResponse,
    );
  }

  @override
  Future<ApiResponse<List<LogbookModel>>> getLogBooks() async {
    ApiResponse response = await dioHttp.get(url: Api.logbook);

    if (response.type != StatusUtil.success) {
      return ApiResponse<List<LogbookModel>>(
        success: response.success,
        message: response.message,
        type: response.type,
        data: const [],
      );
    }

    final List<dynamic> dataList = response.data as List<dynamic>;

    final List<LogbookModel> logBookList = dataList
        .map((item) => LogbookModel.fromJson(item as Map<String, dynamic>))
        .toList();

    return ApiResponse<List<LogbookModel>>(
      success: response.success,
      message: response.message,
      type: response.type,
      data: logBookList,
    );
  }

  @override
  Future<ApiResponse<String>> deletelogbooks(int id) async {
    ApiResponse response = await dioHttp.delete(url: "${Api.logbook}/$id");

    return ApiResponse(
      success: response.success,
      message: response.message,
      type: response.type,
      data: response.data,
    );
  }

  @override
  Future<ApiResponse<LogbookModel>> updatelogbooks(
    int id,
    LogbookRequestModel request,
  ) async {
    ApiResponse response = await dioHttp.put(
      url: "${Api.logbook}/$id",
      data: request.toJson(),
    );

    if (response.type != StatusUtil.success) {
      return ApiResponse(
        success: response.success,
        message: response.message,
        type: response.type,
      );
    }
    return ApiResponse(
      success: response.success,
      message: response.message,
      type: response.type,
      data: response.data != null ? LogbookModel.fromJson(response.data) : null,
    );
  }
}
