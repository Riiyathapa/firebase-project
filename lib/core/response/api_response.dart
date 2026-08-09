import 'package:firebase_implementation/utils/status_util.dart';

class ApiResponse<T> {
  final String message;
  final T? data;
  final StatusUtil type;

  ApiResponse({required this.message, required this.type, this.data});
}
