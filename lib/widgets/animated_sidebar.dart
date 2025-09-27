import 'package:flutter/material.dart';

class AnimatedSidebar extends StatelessWidget {
  final bool isAdmin;
  const AnimatedSidebar({super.key, required this.isAdmin});

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Drawer(
      backgroundColor: isDark ? Colors.black87 : Colors.white,
      child: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 20),
            CircleAvatar(
              radius: 40,
              backgroundImage: NetworkImage('https://i.pravatar.cc/150'),
            ),
            const SizedBox(height: 12),
            Text(
              isAdmin ? 'Admin User' : 'Normal User',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
                color: isDark ? Colors.white : Colors.black,
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView(
                children: [
                  _menuTile(Icons.home, 'Home'),
                  _menuTile(Icons.calendar_today, 'Calendar'),
                  if (isAdmin) _menuTile(Icons.add, 'Add Event'),
                  _menuTile(Icons.event, 'My Events'),
                  _menuTile(Icons.settings, 'Settings'),
                  _menuTile(Icons.logout, 'Logout'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _menuTile(IconData icon, String title) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      onTap: () {},
    );
  }
}
