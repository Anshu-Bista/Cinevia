import 'package:cinevia/theme/app_color.dart';
import 'package:material_ui/material_ui.dart';

class PageIndicatorWidget extends StatelessWidget {
  const new({
    super.key,
    required this.currentIndex,
    required this.itemCount,
    this.activeColor = AppColor.primary,
    this.inactiveColor = AppColor.textMuted,
    this.inactiveBorderColor,
    this.dotSize = 8,
    this.spacing = 8,
    this.activeWidth = 20,
  });

  final int currentIndex;
  final int itemCount;
  final Color activeColor;
  final Color inactiveColor;
  final Color? inactiveBorderColor;
  final double dotSize;
  final double spacing;
  final double activeWidth;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        itemCount,
        (index) {
          final bool isActive = index == currentIndex;

          return AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            margin: EdgeInsets.symmetric(horizontal: spacing / 2),
            width: isActive ? activeWidth : dotSize,
            height: dotSize,
            decoration: BoxDecoration(
              color: isActive ? activeColor : inactiveColor,
              borderRadius: BorderRadius.circular(dotSize),
              border: !isActive && inactiveBorderColor != null
                  ? Border.all(color: inactiveBorderColor!)
                  : null,
            ),
          );
        },
      ),
    );
  }
}