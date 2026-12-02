import 'package:flutter/material.dart';

class Customtextfiled extends StatelessWidget {
  final String label, hint;
  final IconData customIcon;
  final bool obscure;
  TextEditingController controller;
  Customtextfiled({
    super.key,
    required this.label,
    required this.hint,
    required this.customIcon,
    this.obscure = false,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 6,

      child: TextFormField(
        controller: controller,
        obscureText: obscure,
        decoration: InputDecoration(
          hintText: hint,
          labelText: label,
          suffixIcon: Icon(customIcon),
        ),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return "please enter your data";
          }
          if (label == "Name" && value.length < 3) {
            return "Name valied";
          }
          if (label == "Phone" && value.length < 11) {
            return "phone valied";
          }
          if (label == "Email" && !value.contains("@gmail.com")) {
            return "Email valied";
          }
          if (label == "Password" && value.length < 8) {
            return "Password valied";
          }
          return null;
        },
      ),
    );
  }
}
