import 'dart:io';
import 'package:firebase_implementation/features/home%20page/add_products/bloc/add_product_bloc.dart';
import 'package:firebase_implementation/features/home%20page/add_products/bloc/add_product_event.dart';
import 'package:firebase_implementation/features/home%20page/add_products/bloc/add_product_state.dart';
import 'package:firebase_implementation/shared_widget/custom_elevated.dart';
import 'package:firebase_implementation/shared_widget/custom_textfieldform.dart';
import 'package:firebase_implementation/utils/status_util.dart';
import 'package:firebase_implementation/utils/string_const.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

class AddProductPage extends StatelessWidget {
  AddProductPage({super.key});
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _priceController = TextEditingController();
  final _descriptionController = TextEditingController();

  Future<void> _pickImage(BuildContext context) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
    );

    if (pickedFile != null && context.mounted) {
      context.read<AddProductBloc>().add(
        PickProductImageEvent(File(pickedFile.path)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(addProductsStr),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Image Picker Container
                BlocBuilder<AddProductBloc, AddProductState>(
                  buildWhen: (previous, current) =>
                      previous.imageFile != current.imageFile,
                  builder: (context, state) {
                    return GestureDetector(
                      onTap: () => _pickImage(context),
                      child: Container(
                        height: 150,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Colors.grey[200],
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: state.imageFile == null
                            ? Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.add_a_photo,
                                    size: 40,
                                    color: Colors.grey,
                                  ),
                                  SizedBox(height: 8),
                                  Text("Select Image"),
                                ],
                              )
                            : ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Image.file(
                                  state
                                      .imageFile!, // Fixed: referencing BLoC state instead of unused local field
                                  height: 150,
                                  width: double.infinity,
                                  fit: BoxFit.cover,
                                ),
                              ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 20),
                CustomTextfieldForm(
                  hintText: productNameStr,
                  controller: _nameController,
                  validator: (value) => value == null || value.trim().isEmpty
                      ? productNameValidationStr
                      : null,
                ),
                CustomTextfieldForm(
                  hintText: priceStr,
                  controller: _priceController,
                  validator: (value) => value == null || value.trim().isEmpty
                      ? priceValidationStr
                      : null,
                ),
                CustomTextfieldForm(
                  hintText: descriptionStr,
                  controller: _descriptionController,
                  maxLines: 4,
                ),
                const SizedBox(height: 20),
                BlocConsumer<AddProductBloc, AddProductState>(
                  listener: (context, state) {
                    if (state.status == StatusUtil.success) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(state.message ?? 'Product added'),
                        ),
                      );
                      Navigator.pop(context);
                    } else if (state.status == StatusUtil.failure) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            state.message ?? 'Failed to add product',
                          ),
                        ),
                      );
                    }
                  },
                  builder: (context, state) {
                    final isLoading = state.status == StatusUtil.loading;
                    return CustomElevated(
                      backgroundColor: Colors.white,
                      borderRadius: 30,
                      onPressed: isLoading
                          ? null
                          : () {
                              if (_formKey.currentState!.validate()) {
                                context.read<AddProductBloc>().add(
                                  AddProductButtonEvent(
                                    productName: _nameController.text,
                                    price: _priceController.text,
                                    description: _descriptionController.text,
                                    imageFile: state.imageFile,
                                  ),
                                );
                              }
                            },
                      child: isLoading
                          ? SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 2,
                              ),
                            )
                          : Text(
                              saveProductStr,
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
