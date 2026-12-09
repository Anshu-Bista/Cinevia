import 'package:flutter/material.dart';

class MyTextFieldWidget extends StatelessWidget {
  const new({
    super.key,
    required this.controller,
    required this.labelText,
    required this.errorText,
    this.isObscure = false,

    required this.suffixIcon,
    this.onSuffixPressed,
  });

  final TextEditingController controller;
  final String labelText;
  final String errorText;
  final bool isObscure;

  final IconData suffixIcon;
  final VoidCallback? onSuffixPressed;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: isObscure,
      controller: controller,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        filled: true,
        fillColor: const Color.fromARGB(255, 238, 237, 234),
        labelText: labelText,
        border: OutlineInputBorder(),
        suffixIcon: IconButton(
          onPressed: onSuffixPressed,
          icon: Icon(suffixIcon),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(color: Colors.deepPurple),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(color: Colors.deepPurple),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(color: Colors.black),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(color: Colors.black),
        ),
      ),
      cursorColor: Colors.indigo,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return errorText;
        }
        return null;
      },
    );
  }
}
