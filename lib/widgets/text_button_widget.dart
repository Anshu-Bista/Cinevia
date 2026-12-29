import 'package:cinevia/theme/app_color.dart';
import 'package:cinevia/theme/app_text_style.dart';
import 'package:material_ui/material_ui.dart';

class MyTextButtonWidget extends StatelessWidget {
  const new({
    super.key,
    required this.text,
    required this.onPressed,
    this.fontSize = 16,
    this.textColor = AppColor.secondary,
    this.backgroundColor = Colors.transparent,
  });

  final String text;
  final VoidCallback? onPressed;
  final double fontSize;
  final Color textColor;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      style: TextButton.styleFrom(
        foregroundColor: textColor,
        backgroundColor: backgroundColor,
        textStyle: AppTextStyle.button.copyWith(
          fontSize: fontSize,
        ),
      ),
      onPressed: onPressed,
      child: Text(text),
    );
  }
}