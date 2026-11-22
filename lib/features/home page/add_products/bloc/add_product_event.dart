import 'dart:io';

import 'package:equatable/equatable.dart';

class AddProductEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class AddProductButtonEvent extends AddProductEvent {
  final String name;
  final String price;
  final String description;
  final File? imageFile;

  AddProductButtonEvent({
    required this.name,
    required this.price,
    required this.description,
    required this.imageFile,
  });

  @override
  List<Object?> get props => [name, price, description, imageFile];
}

class PickProductImageEvent extends AddProductEvent {
  final File imageFile;
  PickProductImageEvent(this.imageFile);

  @override
  List<Object?> get props => [imageFile];
}

class DeleteProductEvent extends AddProductEvent {
  final String id;

  DeleteProductEvent(this.id);

  @override
  List<Object?> get props => [id];
}

class UpdateProductEvent extends AddProductEvent {
  final String id;
  final String name;
  final String price;
  final String description;
  final File? imageFile;
  final String imageUrl;

  UpdateProductEvent({
    required this.id,
    required this.name,
    required this.price,
    required this.description,
    this.imageFile,
    required this.imageUrl,
  });

  @override
  List<Object?> get props => [
    id,
    name,
    price,
    description,
    imageFile,
    imageUrl,
  ];
}

class ResetProductFormEvent extends AddProductEvent {
  @override
  List<Object?> get props => [];
}
