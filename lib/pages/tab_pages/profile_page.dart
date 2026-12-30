import 'package:cinevia/pages/login_page.dart';
import 'package:cinevia/theme/app_color.dart';
import 'package:cinevia/theme/app_text_style.dart';
import 'package:cinevia/widgets/profile_menu_item_widget.dart';
import 'package:cinevia/widgets/text_button_widget.dart';
import 'package:material_ui/material_ui.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  int selectedIndex = 0;

  // Content displayed when a menu item is selected
  final List<Widget> profilePages = [
    const Center(child: Text('My Bookings')),
    const Center(child: Text('My Watchlist')),
    const Center(child: Text('Personal Information')),
    const Center(child: Text('Account Settings')),
  ];

  // Menu items displayed in the Profile page
  final List<Map<String, dynamic>> menuItems = [
    {'icon': Icons.confirmation_number, 'title': 'My Bookings'},
    {'icon': Icons.bookmark, 'title': 'My Watchlist'},
    {'icon': Icons.person, 'title': 'Personal Information'},
    {'icon': Icons.settings, 'title': 'Account Settings'},
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              ClipOval(
                child: Image.asset(
                  'assets/images/maya.png',
                  width: 70,
                  height: 70,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 12),
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Maya Bennet', style: AppTextStyle.bodyLarge),
                  Text('Member since 2024', style: AppTextStyle.label),
                ],
              ),
            ],
          ),

          const SizedBox(height: 40),

          //Profile Menu
          ...List.generate(menuItems.length, (index) {
            final item = menuItems[index];

            return Padding(
              padding: const .only(bottom: 6),
              child: ProfileMenuItemWidget(
                icon: item['icon'],
                title: item['title'],
                isSelected: selectedIndex == index,
                onTap: () {
                  setState(() {
                    selectedIndex = index;
                  });
                },
              ),
            );
          }),
          const Spacer(),

          MyTextButtonWidget(
            text: 'Sign out',
            textColor: AppColor.error,
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const LoginPage(),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
