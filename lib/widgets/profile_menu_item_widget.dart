import 'package:material_ui/material_ui.dart';

class ProfileMenuItemWidget extends StatelessWidget {
  const ProfileMenuItemWidget({
    super.key,
    required this.icon,
    required this.title,
    required this.isSelected,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 48,
        width: double.infinity,
        padding: const .all(8),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF29251A) : Colors.transparent,
          borderRadius: BorderRadius.circular(5),
          border: isSelected
              ? const Border(
                  left: BorderSide(
                    color: Color.fromARGB(255, 192, 145, 5),
                    width: 3,
                  ),
                )
              : null,
        ),

        child: Row(
          children: [
            Icon(
              icon,
              color: isSelected
                  ? const Color.fromARGB(255, 192, 145, 5)
                  : Colors.grey,
            ),
            const SizedBox(
              width: 14,
            ),
            Text(
              title,
              style: TextStyle(
                fontSize: 16,
                color: isSelected ? Colors.black : Colors.grey,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
