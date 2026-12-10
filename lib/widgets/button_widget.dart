import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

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
    this.pressedColor,
  });

  final String text;
  final VoidCallback? onPressed;

  final double fontSize;
  final double? width;
  final double? height;

  final Color backgroundColor;
  final Color foregroundColor;
  final Color? borderColor;
  final Color? pressedColor;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          foregroundColor: foregroundColor,
          overlayColor: pressedColor,
          elevation: 2,
          textStyle: TextStyle(fontSize: fontSize, fontWeight: .bold),
          side: borderColor != null
              ? BorderSide(color: borderColor!)
              : BorderSide.none,
          shape: RoundedRectangleBorder(borderRadius: .circular(15)),
        ),
        onPressed: onPressed,
        child: Text(text),
      ),
    );
  }
}
