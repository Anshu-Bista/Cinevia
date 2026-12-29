
import 'package:cinevia/theme/app_color.dart';
import 'package:material_ui/material_ui.dart';

class MyButtonWidget extends StatelessWidget {
  const new({
    super.key,
    required this.text,
    required this.onPressed,
    this.fontSize = 16,
    this.width,
    this.height,
    this.backgroundColor = AppColor.primary,
    this.foregroundColor = AppColor.textPrimary,
    this.borderColor,
  });

  final String text;
  final VoidCallback? onPressed;
  final double fontSize;
  final double? width;
  final double? height;
  final Color backgroundColor;
  final Color foregroundColor;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          foregroundColor: foregroundColor,
          textStyle: TextStyle(
            fontSize: fontSize,
            fontWeight: FontWeight.bold,
          ),
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          side: borderColor != null
              ? BorderSide(color: borderColor!)
              : BorderSide.none,
        ),
        onPressed: onPressed,
        child: Text(text),
      ),
    );
  }
}
