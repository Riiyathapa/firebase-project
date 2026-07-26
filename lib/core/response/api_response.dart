import 'package:firebase_implementation/utils/status_util.dart';

class ApiResponse<T> {
  final bool success;
  final String message;
  final T? data;
  final StatusUtil type;

  ApiResponse({
    required this.success,
    required this.message,
    required this.type,
    this.data,
  });
}
