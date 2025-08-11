import 'package:flutter/material.dart';

class AppTextField extends StatelessWidget {
  FormFieldValidator<String>? validator;
  TextEditingController controller;
  String hintText;
  TextStyle hintStyle;
  FocusNode focusNode;
  bool isError;
  String errorText;

  AppTextField({
    super.key,
    required this.validator,
    required this.controller,
    required this.hintText,
    required this.hintStyle,
    required this.focusNode,
    required this.isError,
    required this.errorText,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      focusNode: focusNode,
      controller: controller,
      decoration: InputDecoration(
        border: InputBorder.none,
        hintText: hintText,
        hintStyle: hintStyle,
        errorText: isError ? errorText : null,
      ),
    );
  }
}
