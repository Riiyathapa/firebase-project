import 'package:flutter/material.dart';

class CustomTextfieldForm extends StatelessWidget {
  String? labelText;
  AutovalidateMode? autovalidateMode;
  String? Function(String?)? validator;
  Function(String)? onChanged;
  String? hintText;
  InputBorder? enabledBorder;
  InputBorder? focusedBorder;
  Widget? suffixIcon;
  Widget? prefixIcon;
  final bool obscureText;
  String? initialValue;
  TextEditingController? controller;
  TextInputType? keyboardType;
  int? maxLines;

  CustomTextfieldForm( {
    super.key,
    this.labelText,
    this.validator,
    this.autovalidateMode,
    this.onChanged,
    this.hintText,
    this.enabledBorder,
    this.focusedBorder,
    this.suffixIcon,
    this.prefixIcon,
    this.obscureText = false,
    this.initialValue,
    this.controller,
    this.keyboardType,
    this.maxLines,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextFormField(
        initialValue: initialValue,
        onChanged: onChanged,
        validator: validator,
        keyboardType: keyboardType,
        maxLines: obscureText ? 1 : (maxLines ?? 1),
        controller: controller,
        obscureText: obscureText,
        autovalidateMode: autovalidateMode,
        decoration: InputDecoration(
          suffixIcon: suffixIcon,
          prefixIcon: prefixIcon,
          labelText: labelText,
          hintText: hintText,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(11)),
          enabledBorder:
              enabledBorder ??
              OutlineInputBorder(
                borderRadius: BorderRadius.circular(11),
                borderSide: BorderSide(color: Colors.purple),
              ),
          focusedBorder:
              focusedBorder ??
              OutlineInputBorder(
                borderRadius: BorderRadius.circular(11),
                borderSide: BorderSide(color: Colors.purple),
              ),
        ),
      ),
    );
  }
}
