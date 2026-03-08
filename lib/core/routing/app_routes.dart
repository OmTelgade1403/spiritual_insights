import 'package:flutter/material.dart';
import 'package:spiritual_insights/features/home/presentation/pages/home_screen.dart';
import 'package:spiritual_insights/features/jap_mala/presentation/pages/jap_mala_screen.dart';
import 'package:spiritual_insights/features/ai_guide/presentation/pages/ai_guide_screen.dart';
import 'package:spiritual_insights/features/kids_zone/presentation/pages/kids_zone_screen.dart';
import 'package:spiritual_insights/features/audio/presentation/pages/audio_screen.dart';
import 'package:spiritual_insights/features/videos/presentation/pages/videos_screen.dart';
import 'package:spiritual_insights/features/books/presentation/pages/books_screen.dart';
import 'package:spiritual_insights/features/auth/presentation/pages/splash_screen.dart';
import 'package:spiritual_insights/features/auth/presentation/pages/welcome_screen.dart';
import 'package:spiritual_insights/features/auth/presentation/pages/signin_screen.dart';
import 'package:spiritual_insights/features/auth/presentation/pages/signup_screen.dart';

class AppRoutes {
  static const String splash = '/splash';
  static const String welcome = '/welcome';
  static const String signIn = '/sign_in';
  static const String signUp = '/sign_up';
  static const String home = '/';
  static const String japMala = '/jap_mala';
  static const String aiGuide = '/ai_guide';
  static const String kidsZone = '/kids_zone';
  static const String audio = '/audio';
  static const String videos = '/videos';
  static const String books = '/books';
  static const String settings = '/settings';

  static Route<dynamic> generateRoute(RouteSettings routeSettings) {
    switch (routeSettings.name) {
      case splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case welcome:
        return MaterialPageRoute(builder: (_) => const WelcomeScreen());
      case signIn:
        return MaterialPageRoute(builder: (_) => const SignInScreen());
      case signUp:
        return MaterialPageRoute(builder: (_) => const SignUpScreen());
      case home:
        return MaterialPageRoute(builder: (_) => const HomeScreen());
      case japMala:
        return MaterialPageRoute(builder: (_) => const JapMalaScreen());
      case aiGuide:
        return MaterialPageRoute(builder: (_) => const AiGuideScreen());
      case kidsZone:
        return MaterialPageRoute(builder: (_) => const KidsZoneScreen());
      case audio:
        return MaterialPageRoute(builder: (_) => const AudioScreen());
      case videos:
        return MaterialPageRoute(builder: (_) => const VideosScreen());
      case books:
        return MaterialPageRoute(builder: (_) => const BooksScreen());
      case settings:
        return MaterialPageRoute(builder: (_) => const SettingsScreen());
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            appBar: AppBar(title: const Text('Error')),
            body: const Center(child: Text('Route not found')),
          ),
        );
    }
  }
}

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings'), elevation: 0),
      body: ListView(
        children: [
          const SizedBox(height: 16),
          ListTile(
            leading: const Icon(Icons.language),
            title: const Text('Language'),
            subtitle: const Text('English'),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.brightness_4),
            title: const Text('Theme'),
            subtitle: const Text('System'),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.accessibility),
            title: const Text('Age Group'),
            subtitle: const Text('Adults'),
            onTap: () {},
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.info),
            title: const Text('About'),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.privacy_tip),
            title: const Text('Privacy Policy'),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.description),
            title: const Text('Terms & Conditions'),
            onTap: () {},
          ),
        ],
      ),
    );
  }
}
