import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'screens/login_screen.dart';
import 'screens/signup_screen.dart';
import 'screens/user/user_home.dart';
import 'screens/user/profile_screen.dart';
import 'screens/user/booked_events_screen.dart';
import 'screens/user/wishlist_screen.dart';
import 'screens/user/settings_screen.dart';
import 'widgets/moving_background.dart';
import 'widgets/animated_sidebar.dart';
import 'widgets/event_card.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Club Event App',
      theme: ThemeData(
        primarySwatch: Colors.orange,
        useMaterial3: true,
      ),
      initialRoute: '/login',
      routes: {
        '/login': (context) => const LoginScreen(),
        '/signup': (context) => const SignupScreen(),
        '/userHome': (context) => UserHome(email: 'user@example.com'),
        '/profile': (context) => const ProfileScreen(),
        '/booked': (context) => BookedEventsScreen(),
        '/wishlist': (context) => WishlistScreen(),
        '/settings': (context) => const SettingsScreen(),
      },
    );
  }
}
