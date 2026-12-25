import 'package:material_ui/material_ui.dart';

class MyButtonWidget extends StatelessWidget {
  const new({
    super.key,
    required this.text,
    required this.onPressed,

    this.fontSize = 16,
    this.width,
    this.height,

    this.backgroundColor = const Color.fromARGB(255, 192, 145, 5),
    this.foregroundColor = Colors.white,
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
        style: ButtonStyle(
          backgroundColor: WidgetStateColor.resolveWith(
            (states) => states.contains(WidgetState.pressed)
                ? foregroundColor
                : backgroundColor,
          ),

          foregroundColor: WidgetStateColor.resolveWith(
            (states) => states.contains(WidgetState.pressed)
                ? backgroundColor
                : foregroundColor,
          ),
          elevation: WidgetStatePropertyAll(2),
          textStyle: WidgetStatePropertyAll(
            TextStyle(fontSize: fontSize, fontWeight: .bold),
          ),
          side: WidgetStatePropertyAll(
            borderColor != null
                ? BorderSide(color: borderColor!)
                : BorderSide.none,
          ),
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(borderRadius: .circular(15)),
          ),
        ),
        onPressed: onPressed,
        child: Text(text),
      ),
    );
  }
}
