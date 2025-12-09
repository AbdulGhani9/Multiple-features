import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final bool isPassword;
  final IconData prefixIcon;
  final String? Function(String?)? validator;
  final TextInputType keyboardType;

  const CustomTextField({
    super.key,
    required this.controller,
    required this.hintText,
    this.isPassword = false,
    required this.prefixIcon,
    this.validator,
    this.keyboardType = TextInputType.text,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: isPassword,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        prefixIcon: Icon(prefixIcon),
        hintText: hintText,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      validator: validator ??
          (value) {
            if (value == null || value.isEmpty) {
              return "Please enter $hintText";
            }
            if (isPassword && value.length < 6) {
              return "Password must be 6+ chars";
            }
            if (!isPassword && hintText.toLowerCase() == "email") {
              if (!RegExp(r'\S+@\S+\.\S+').hasMatch(value)) {
                return "Enter a valid email";
              }
            }
            return null;
          },
    );
  }
}
