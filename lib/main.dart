import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:audio_service/audio_service.dart';
import 'firebase_options.dart';
import 'core/di/service_locator.dart';
import 'app.dart';

// Audio Features
import 'features/audio/services/audio_handler.dart';
import 'features/audio/controllers/audio_controller.dart';

late SpiritualAudioHandler _audioHandler;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase first
  try {
    if (Firebase.apps.isEmpty) {
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );
      debugPrint('✅ Firebase initialized successfully');
    }
  } catch (e) {
    debugPrint('❌ Firebase initialization error: $e');
    debugPrint('⚠️ Some features may not work without Firebase. '
        'Check your firebase_options.dart configuration.');
    // Don't rethrow - allow app to continue with degraded functionality
  }

  // Initialize Service Locator
  setupServiceLocator();

  // Start the actual Audio Service Handler
  try {
    _audioHandler = await AudioService.init(
      builder: () => SpiritualAudioHandler(),
      config: const AudioServiceConfig(
        androidNotificationChannelId: 'com.ryanheise.bg_demo.channel.audio',
        androidNotificationChannelName: 'Audio playback',
        androidNotificationOngoing: true,
      ),
    );
  } catch (e) {
    debugPrint('AudioService initialization error: $e');
    // Create a fallback audio handler if init fails
    _audioHandler = SpiritualAudioHandler();
  }

  runApp(
    ProviderScope(
      overrides: [
        audioHandlerProvider.overrideWithValue(_audioHandler),
      ],
      child: const SpiritualInsightsApp(),
    ),
  );
}
