import 'dart:io';
import 'package:firebase_implementation/features/home%20page/add_products/bloc/add_product_bloc.dart';
import 'package:firebase_implementation/features/home%20page/add_products/bloc/add_product_event.dart';
import 'package:firebase_implementation/features/home%20page/add_products/bloc/add_product_state.dart';
import 'package:firebase_implementation/features/home%20page/login/model/add_product_model.dart';
import 'package:firebase_implementation/shared_widget/custom_elevated.dart';
import 'package:firebase_implementation/shared_widget/custom_textfieldform.dart';
import 'package:firebase_implementation/utils/status_util.dart';
import 'package:firebase_implementation/utils/string_const.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

class AddProductPage extends StatefulWidget {
  final AddProductModel? product;

  const AddProductPage({super.key, this.product});

  @override
  State<AddProductPage> createState() => _AddProductPageState();
}

class _AddProductPageState extends State<AddProductPage> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _priceController = TextEditingController();
  final _descriptionController = TextEditingController();

  bool get isEditing => widget.product != null;

  @override
  void initState() {
    super.initState();

    // Clear previously selected image whenever this page opens.
    context.read<AddProductBloc>().add(ResetProductFormEvent());

    // Fill fields when editing an existing product.
    if (isEditing) {
      _nameController.text = widget.product!.name;
      _priceController.text = widget.product!.price;
      _descriptionController.text = widget.product!.description;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _priceController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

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
        title: Text(
          isEditing ? 'Edit Product' : addProductsStr,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Product Image
                BlocBuilder<AddProductBloc, AddProductState>(
                  buildWhen: (previous, current) =>
                      previous.imageFile != current.imageFile,
                  builder: (context, state) {
                    return GestureDetector(
                      onTap: () => _pickImage(context),
                      child: Container(
                        height: 180,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Colors.grey[200],
                          border: Border.all(
                            color: Colors.grey.shade300,
                          ),
                        ),
                        child: state.imageFile != null
                            ? ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Image.file(
                                  state.imageFile!,
                                  height: double.infinity,
                                  width: double.infinity,
                                  fit: BoxFit.cover,
                                ),
                              )
                            : isEditing
                                ? ClipRRect(
                                    borderRadius: BorderRadius.circular(12),
                                    child: Image.network(
                                      widget.product!.imageUrl,
                                      height: double.infinity,
                                      width: double.infinity,
                                      fit: BoxFit.cover,
                                      errorBuilder: (context, error, stackTrace) {
                                        return const Center(
                                          child: Icon(
                                            Icons.broken_image,
                                            size: 45,
                                          ),
                                        );
                                      },
                                    ),
                                  )
                                : Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      CircleAvatar(
                                        radius: 28,
                                        child: Icon(
                                          Icons.add_a_photo_outlined,
                                          size: 28,
                                          color: Colors.grey.shade700,
                                        ),
                                      ),
                                      const SizedBox(height: 8),
                                      const Text(
                                        "Upload Product Image",
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      const SizedBox(height: 5),
                                      Text(
                                        "Tap to select from gallery",
                                        style: TextStyle(
                                          color: Colors.grey.shade600,
                                          fontSize: 13,
                                        ),
                                      ),
                                    ],
                                  ),
                      ),
                    );
                  },
                ),

                const SizedBox(height: 12),

                CustomTextfieldForm(
                  labelText: productNameStr,
                  controller: _nameController,
                  validator: (value) =>
                      value == null || value.trim().isEmpty
                          ? productNameValidationStr
                          : null,
                ),

                const SizedBox(height: 12),

                CustomTextfieldForm(
                  labelText: priceStr,
                  controller: _priceController,
                  validator: (value) =>
                      value == null || value.trim().isEmpty
                          ? priceValidationStr
                          : null,
                ),

                const SizedBox(height: 12),

                CustomTextfieldForm(
                  labelText: descriptionStr,
                  controller: _descriptionController,
                  maxLines: 4,
                ),

                const SizedBox(height: 12),

                // Add / Update Button
                BlocConsumer<AddProductBloc, AddProductState>(
                  listener: (context, state) {
                    if (state.status == StatusUtil.success) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            state.message ?? 'Product saved successfully',
                          ),
                        ),
                      );

                      Navigator.pop(context);
                    } else if (state.status == StatusUtil.failure) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            state.message ?? 'Failed to save product',
                          ),
                        ),
                      );
                    }
                  },
                  builder: (context, state) {
                    final isLoading = state.status == StatusUtil.loading;

                    return Center(
                      child: CustomElevated(
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white,
                        borderRadius: 40,
                        width: 200,
                        onPressed: isLoading
                            ? null
                            : () {
                                if (_formKey.currentState!.validate()) {
                                  if (isEditing) {
                                    context.read<AddProductBloc>().add(
                                          UpdateProductEvent(
                                            id: widget.product!.id!,
                                            name: _nameController.text.trim(),
                                            price: _priceController.text.trim(),
                                            description: _descriptionController.text.trim(),
                                            imageUrl: widget.product!.imageUrl,
                                            imageFile: state.imageFile,
                                          ),
                                        );
                                  } else {
                                    context.read<AddProductBloc>().add(
                                          AddProductButtonEvent(
                                            name: _nameController.text.trim(),
                                            price: _priceController.text.trim(),
                                            description: _descriptionController.text.trim(),
                                            imageFile: state.imageFile,
                                          ),
                                        );
                                  }
                                }
                              },
                        child: isLoading
                            ? const SizedBox(
                                height: 20,
                                width: 20,
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 2,
                                ),
                              )
                            : Text(
                                isEditing ? 'Update Product' : saveProductStr,
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                ),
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
