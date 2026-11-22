import 'dart:io';

import 'package:equatable/equatable.dart';
import 'package:firebase_implementation/features/home%20page/login/model/add_product_model.dart';
import 'package:firebase_implementation/utils/status_util.dart';

class AddProductState extends Equatable {
  final StatusUtil status;
  final String? message;
  final String? imageUrl;
  final File? imageFile;
  final List<AddProductModel> products;

  const AddProductState({
    this.status = StatusUtil.initial,
    this.message,
    this.imageUrl,
    this.imageFile,
    this.products = const [],
  });
  AddProductState copyWith({
    StatusUtil? status,
    String? message,
    File? imageFile,
    String? imageUrl,
    List<AddProductModel>? products,
    bool clearImage = false,
  }) {
    return AddProductState(
      status: status ?? this.status,
      message: message,
      imageUrl: clearImage ? null : imageUrl ?? this.imageUrl,
      imageFile: clearImage ? null : imageFile ?? this.imageFile,
      products: products ?? this.products,
    );
  }

  @override
  List<Object?> get props => [status, message, imageUrl, imageFile, products];
}
