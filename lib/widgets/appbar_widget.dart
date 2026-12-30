import 'package:cinevia/theme/app_color.dart';
import 'package:cinevia/theme/app_text_style.dart';
import 'package:material_ui/material_ui.dart';

class AppBarWidget extends StatelessWidget implements PreferredSizeWidget {
  const new({
    super.key,
    required this.location,
    this.showSearch = false,
    this.onSearchPressed,
  });

  final String location;
  final bool showSearch;
  final VoidCallback? onSearchPressed;

  @override
  Size get preferredSize => const Size.fromHeight(76);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      toolbarHeight: 76,
      automaticallyImplyLeading: false,
      backgroundColor: AppColor.background,
      elevation: 0,
      scrolledUnderElevation: 0,
      titleSpacing: 16,

      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            'assets/images/logo.png',
            width: 100,
            height: 35,
            fit: BoxFit.contain,
          ),
          Row(
            children: [
              const Icon(
                Icons.location_on_outlined,
                size: 14,
                color: AppColor.primary,
              ),
              const SizedBox(width: 4),
              Text(
                location,
                style: AppTextStyle.bodySmall,
              ),
            ],
          ),
        ],
      ),

      actions: [
        if (showSearch)
          IconButton(
            onPressed: onSearchPressed,
            icon: const Icon(
              Icons.search,
              size: 25,
              color: AppColor.primary,
            ),
          ),
        const SizedBox(width: 8),
      ],
    );
  }
}
