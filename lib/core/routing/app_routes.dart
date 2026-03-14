import 'package:flutter/material.dart';
import 'package:spiritual_insights/features/home/presentation/pages/home_screen_improved.dart';
import 'package:spiritual_insights/features/home/presentation/pages/devotional_alarm_screen.dart';
import 'package:spiritual_insights/features/home/presentation/pages/jap_reminder_screen.dart';
import 'package:spiritual_insights/features/home/presentation/pages/enhanced_home_screen.dart';
import 'package:spiritual_insights/features/jap_mala/presentation/pages/jap_mala_screen.dart';
import 'package:spiritual_insights/features/ai_guide/presentation/pages/ai_guide_screen.dart';
import 'package:spiritual_insights/features/kids_zone/presentation/pages/kids_zone_screen.dart';
import 'package:spiritual_insights/features/kids_zone/presentation/pages/coloring_page_screen.dart';
import 'package:spiritual_insights/features/audio/screens/audio_home_screen.dart';
import 'package:spiritual_insights/features/videos/presentation/pages/videos_screen.dart';
import 'package:spiritual_insights/features/books/presentation/pages/books_screen.dart';
import 'package:spiritual_insights/features/auth/presentation/pages/splash_screen.dart';
import 'package:spiritual_insights/features/auth/presentation/pages/welcome_screen.dart';
import 'package:spiritual_insights/features/auth/presentation/pages/signin_screen.dart';
import 'package:spiritual_insights/features/auth/presentation/pages/signup_screen.dart';
import 'package:spiritual_insights/features/auth/presentation/pages/profile_setup_screen.dart';
import 'package:spiritual_insights/features/auth/presentation/pages/user_profile_screen.dart';
import 'package:spiritual_insights/features/search/pages/search_audio_screen.dart';
import 'package:spiritual_insights/features/search/pages/search_videos_screen.dart';
import 'package:spiritual_insights/features/search/pages/search_books_screen.dart';
import 'package:spiritual_insights/features/ai_devotional/pages/ai_devotional_screen.dart';
import 'package:spiritual_insights/features/auth/presentation/pages/edit_profile_screen.dart';
import 'package:spiritual_insights/features/video/presentation/pages/video_player_screen.dart';
import 'package:spiritual_insights/services/api_service.dart';

class AppRoutes {
  static const String splash = '/splash';
  static const String welcome = '/welcome';
  static const String signIn = '/sign_in';
  static const String signUp = '/sign_up';
  static const String profileSetup = '/profile_setup';
  static const String editProfile = '/edit_profile';
  static const String userProfile = '/user_profile';
  static const String home = '/';
  static const String enhancedHome = '/enhanced_home';
  static const String japMala = '/jap_mala';
  static const String aiGuide = '/ai_guide';
  static const String aiDevotional = '/ai_devotional';
  static const String kidsZone = '/kids_zone';
  static const String coloringPage = '/coloring_page';
  static const String audio = '/audio';
  static const String videos = '/videos';
  static const String videoPlayer = '/video_player';
  static const String books = '/books';
  static const String settings = '/settings';
  static const String devotionalAlarm = '/devotional_alarm';
  static const String japReminder = '/jap_reminder';
  static const String searchAudio = '/search_audio';
  static const String searchVideos = '/search_videos';
  static const String searchBooks = '/search_books';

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
      case profileSetup:
        return MaterialPageRoute(builder: (_) => const ProfileSetupScreen());
      case editProfile:
        return MaterialPageRoute(builder: (_) => const EditProfileScreen());
      case userProfile:
        return MaterialPageRoute(builder: (_) => const UserProfileScreen());
      case home:
        return MaterialPageRoute(builder: (_) => const HomeScreenImproved());
      case enhancedHome:
        return MaterialPageRoute(builder: (_) => const EnhancedHomeScreen());
      case japMala:
        return MaterialPageRoute(builder: (_) => const JapMalaScreen());
      case aiGuide:
        return MaterialPageRoute(builder: (_) => const AiGuideScreen());
      case aiDevotional:
        return MaterialPageRoute(builder: (_) => const AIDevotionalScreen());
      case kidsZone:
        return MaterialPageRoute(builder: (_) => const KidsZoneScreen());
      case coloringPage:
        return MaterialPageRoute(
          builder: (_) => const ColoringPageScreen(
            pageTitle: 'Krishna Coloring',
            imagePath: 'assets/images/krishna.png',
          ),
        );
      case audio:
        return MaterialPageRoute(builder: (_) => const AudioHomeScreen());
      case videos:
        return MaterialPageRoute(builder: (_) => const VideosScreen());
      case videoPlayer:
        if (routeSettings.arguments is Map<String, String>) {
          final args = routeSettings.arguments as Map<String, String>;
          return MaterialPageRoute(
            builder: (_) => VideoPlayerScreen(
              videoUrl: args['videoUrl'] ?? '',
              videoTitle: args['videoTitle'] ?? 'Video',
              channelName: args['channelName'] ?? 'Channel',
            ),
          );
        }
        return MaterialPageRoute(
          builder: (_) => const VideoPlayerScreen(
            videoUrl: '',
            videoTitle: 'Video',
            channelName: 'Channel',
          ),
        );
      case devotionalAlarm:
        return MaterialPageRoute(builder: (_) => const DevotionalAlarmScreen());
      case japReminder:
        return MaterialPageRoute(builder: (_) => const JapReminderScreen());
      case books:
        return MaterialPageRoute(builder: (_) => const BooksScreen());
      case searchAudio:
        return MaterialPageRoute(builder: (_) => const SearchAudioScreen());
      case searchVideos:
        return MaterialPageRoute(builder: (_) => const SearchVideosScreen());
      case searchBooks:
        return MaterialPageRoute(builder: (_) => const SearchBooksScreen());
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
