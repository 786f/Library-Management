import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class BookTexttField extends StatelessWidget{
  final TextEditingController controller;
  final String label;
  final String? hintText;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;
  final bool obscureText;
  BookTexttField({
    required this.controller,
    required this.label,
    this.hintText,
    this.keyboardType,
    this.validator,
    this.obscureText = false,
    Key? key,
});

  @override
  Widget build(BuildContext context) {
     return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      obscureText: obscureText,
      decoration: InputDecoration(
        labelText: label,
        hintText: hintText,
        border: OutlineInputBorder(),
      ),
      validator: validator,
    );
  }
}