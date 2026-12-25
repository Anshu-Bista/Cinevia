import 'package:material_ui/material_ui.dart';

class TextFormFielddWidget extends StatelessWidget {
  const new({
    super.key,
    required this.controller,
    required this.labelText,
    required this.errorText,
    this.isObscure = false,

    required this.suffixIcon,
    this.onSuffixPressed,

    this.validator,
    this.keyboardType = TextInputType.text,
  });

  final TextEditingController controller;
  final String labelText;
  final String errorText;
  final bool isObscure;

  final IconData suffixIcon;
  final VoidCallback? onSuffixPressed;

  final String? Function(String?)? validator;
  final TextInputType keyboardType;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: isObscure,
      controller: controller,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.white,
        labelText: labelText,
        labelStyle: TextStyle(color: Colors.deepPurple),
        floatingLabelStyle: TextStyle(
          color: Colors.deepPurple,
          fontWeight: .bold,
        ),
        contentPadding: .symmetric(horizontal: 16),
        border: OutlineInputBorder(),
        suffixIcon: IconButton(
          onPressed: onSuffixPressed,
          icon: Icon(suffixIcon, color: Colors.deepPurple),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(color: Colors.deepPurple),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(color: Color.fromARGB(255, 192, 145, 5)),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(color: Colors.black),
        ),
      ),
      cursorColor: Colors.indigo,
      validator:
          validator ??
          (value) {
            if (value == null || value.isEmpty) {
              return errorText;
            }
            return null;
          },
    );
  }
}
