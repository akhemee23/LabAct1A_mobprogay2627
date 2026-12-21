// main.dart
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'screens/home_screen.dart';
import 'screens/newsfeed_screen.dart';
import 'screens/notification_screen.dart';
import 'screens/profile_screen.dart';

void main() => runApp(const RoblesFacebook());

class RoblesFacebook extends StatelessWidget {
  const RoblesFacebook({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(412, 715),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Facebook Replication',
          initialRoute: '/home',
          routes: {
            '/newsfeed': (context) => const NewsFeedScreen(),
            '/home': (context) => const HomeScreen(),
            '/profile': (context) => const ProfileScreen(),
            '/notification': (context) => Scaffold(
              appBar: AppBar(backgroundColor: Colors.white),
              body: const NotificationScreen(),
            ),
          },
        );
      },
    );
  }
}
