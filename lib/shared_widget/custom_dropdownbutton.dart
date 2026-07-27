import 'package:flutter/material.dart';

class CustomDropdownbutton extends StatelessWidget {
  CustomDropdownbutton({
    super.key,
    required this.list,
    required this.onChanged,
    this.prefixIcon,
    this.suffixIcon,
    this.labelText,
    this.hintText,
    this.initialValue,
    this.validator,
    this.focusedBorder,
    this.enabledBorder,
  });

  final List<String> list;
  final Function(String?) onChanged;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final String? labelText;
  final String? hintText;
  final String? initialValue;
  final String? Function(String?)? validator;
  InputBorder? focusedBorder;
  InputBorder? enabledBorder;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: DropdownButtonFormField<String>(
        initialValue: list.contains(initialValue) ? initialValue : null,
        decoration: InputDecoration(
          suffixIcon: suffixIcon,
          prefixIcon: prefixIcon,
          labelText: labelText,
          hintText: hintText,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          focusedBorder:
              focusedBorder ??
              OutlineInputBorder(
                borderRadius: BorderRadius.circular(11),
                borderSide: BorderSide(color: Colors.purple),
              ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: Colors.purple),
          ),
        ),
        items: list
            .map((e) => DropdownMenuItem<String>(value: e, child: Text(e)))
            .toList(),
        onChanged: onChanged,
        validator: (value) {
          if (value == null || value.isEmpty) {
            return "Please select a role";
          }
          return null;
        },
      ),
    );
  }
}
