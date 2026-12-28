import 'package:material_ui/material_ui.dart';

class PageIndicatorWidget extends StatelessWidget {
  const new({
    super.key,
    required this.itemCount,
    required this.currentIndex,

    this.activeColor = Colors.amber,
    this.inactiveColor = Colors.transparent,
    this.inactiveBorderColor = Colors.amber,

    this.dotSize = 8,
    this.spacing = 8,
  });

  final int itemCount;
  final int currentIndex;

  final Color activeColor;
  final Color inactiveColor;
  final Color? inactiveBorderColor;

  final double dotSize;
  final double spacing;
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(itemCount, (index) {
          final isActive = index == currentIndex;

          return Padding(
            padding: EdgeInsets.only(
              right: index == itemCount - 1 ? 0 : spacing,
            ),
            child: Container(
              width: dotSize,
              height: dotSize,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isActive ? activeColor : inactiveColor,
                border: !isActive && inactiveBorderColor != null
                    ? Border.all(color: inactiveBorderColor!, width: 1.5)
                    : null,
              ),
            ),
          );
        }),
      ),
    );
  }
}
