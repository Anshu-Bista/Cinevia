
import 'package:cinevia/theme/app_color.dart';
import 'package:material_ui/material_ui.dart';

class TextFormFielddWidget extends StatelessWidget {
  const new({
    super.key,
    required this.controller,
    required this.labelText,
    this.errorText,
    this.isObscure = false,
    this.suffixIcon,
    this.onSuffixPressed,
    this.validator,
    this.keyboardType,
  });

  final TextEditingController controller;
  final String labelText;
  final String? errorText;
  final bool isObscure;
  final IconData? suffixIcon;
  final VoidCallback? onSuffixPressed;
  final String? Function(String?)? validator;
  final TextInputType? keyboardType;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: isObscure,
      keyboardType: keyboardType,
      validator: validator,
      cursorColor: AppColor.primary,
      style: const TextStyle(
        color: AppColor.textBlack,
        fontSize: 15,
      ),
      decoration: InputDecoration(
  filled: true,
  fillColor: Colors.white,
  labelText: labelText,
  errorText: errorText,
  labelStyle: const TextStyle(
    color: Colors.grey,
  ),
  suffixIcon: suffixIcon != null
      ? IconButton(
          onPressed: onSuffixPressed,
          icon: Icon(
            suffixIcon,
            color: AppColor.primary,
          ),
        )
      : null,
),
    );
  }
}
