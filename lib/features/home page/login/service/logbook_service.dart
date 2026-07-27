import 'package:firebase_implementation/core/response/api_response.dart';
import 'package:firebase_implementation/features/home%20page/login/model/logbook_request_model.dart';
import 'package:firebase_implementation/features/home%20page/login/model/logbook_response_model.dart';

import '../model/logbook_model.dart';

abstract class LogbookService {
  Future<ApiResponse<LogbookResponseModel>> createlogbooks(
    LogbookRequestModel request,
  );
  Future<ApiResponse<List<LogbookModel>>> getLogBooks();
  Future<ApiResponse<String>> deletelogbooks(int id);
  Future<ApiResponse<LogbookModel>> updatelogbooks(
    int id,LogbookRequestModel request
  );
}
