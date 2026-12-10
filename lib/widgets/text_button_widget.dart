import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class MyTextButtonWidget extends StatelessWidget {
  const new({
    super.key,
    required this.text,
    required this.onPressed,
    this.textColor = Colors.deepPurple,
    this.pressedBorderColor = Colors.amber,
    this.fontSize = 16,
  });

  final String text;
  final VoidCallback onPressed;
  final Color textColor;
  final Color pressedBorderColor;
  final double fontSize;


  @override
  Widget build(BuildContext context) {
return TextButton(
      style: ButtonStyle(
        foregroundColor: WidgetStateProperty.all(textColor),
        textStyle: WidgetStateProperty.all(
          TextStyle(fontSize: fontSize),
        ),
        side: WidgetStateProperty.resolveWith<BorderSide>(
          (states) {
            if (states.contains(WidgetState.pressed)) {
              return BorderSide(
                color: pressedBorderColor,
                width: 2,
              );
            }
            return BorderSide.none;
          },
        ),
      ),
      onPressed: onPressed,
      child: Text(text),
    );
  }
}


