import 'dart:io';

import 'package:equatable/equatable.dart';
import 'package:firebase_implementation/utils/status_util.dart';

class AddProductState extends Equatable {
  final StatusUtil status;
  final String? message;
  final String? imageUrl;
  final File? imageFile;

  const AddProductState({this.status = StatusUtil.initial, this.message,this.imageUrl,this.imageFile,});

  AddProductState copyWith({StatusUtil? status, String? message,File? imageFile,
    String? imageUrl,}) {
    return AddProductState(
      status: status ?? this.status,
      message: message ?? this.message,
      imageUrl: imageUrl ?? this.imageUrl,
      imageFile: imageFile ?? this.imageFile,
    );
  }

  @override
  List<Object?> get props => [status, message,imageUrl,imageFile];
}
