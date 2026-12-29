import 'package:cinevia/widgets/profile_menu_item_widget.dart';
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
    {
      'icon': Icons.confirmation_number,
      'title': 'My Bookings',
    },
    {
      'icon': Icons.bookmark,
      'title': 'My Watchlist',
    },
    {
      'icon': Icons.person,
      'title': 'Personal Information',
    },
    {
      'icon': Icons.settings,
      'title': 'Account Settings',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ...List.generate(menuItems.length, (index) {
          final item = menuItems[index];

          return ProfileMenuItemWidget(
            icon: item['icon'],
            title: item['title'],
            isSelected: selectedIndex == index,
            onTap: () {
              setState(() {
                selectedIndex = index;
              });
            },
          );
        }),
        const SizedBox(height: 20),

        // Selected profile page
        Expanded(
          child: profilePages[selectedIndex],
        ),
      ],
    );
  }
}
