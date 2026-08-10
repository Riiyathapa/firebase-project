import 'dart:io';

import 'package:equatable/equatable.dart';

class AddProductEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class AddProductButtonEvent extends AddProductEvent {
  final String productName;
  final String price;
  final String description;
  final File? imageFile;

  AddProductButtonEvent({
    required this.productName,
    required this.price,
    required this.description,
    required this.imageFile,
  });

  @override
  List<Object?> get props => [productName, price, description, imageFile];
}

class PickProductImageEvent extends AddProductEvent {
  final File imageFile;
  PickProductImageEvent(this.imageFile);

  @override
  List<Object?> get props => [imageFile];
}
