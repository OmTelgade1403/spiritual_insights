import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:spiritual_insights/config/theme_config.dart';
import 'package:spiritual_insights/core/providers/firebase_providers.dart';
import 'package:spiritual_insights/config/app_config.dart';
import '../widgets/digital_mala_widget.dart';

final malaCountProvider = StateProvider<int>((ref) => 0);

class JapMalaScreen extends ConsumerWidget {
  const JapMalaScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentCount = ref.watch(malaCountProvider);
    final userId = ref.watch(currentUserIdProvider);
    final malaRepository = ref.watch(malaSessionRepositoryProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Digital Jap Mala'),
        elevation: 0,
        backgroundColor: AppTheme.backgroundColor,
        foregroundColor: AppTheme.darkText,
      ),
      body: DigitalMala(
        beadCount: AppConfig.defaultBeadCount,
        currentCount: currentCount,
        onBeadTapped: () {
          ref.read(malaCountProvider.notifier).state++;

          // Save to Firebase if user is authenticated
          if (userId != null) {
            malaRepository.incrementDailyCount(userId, currentCount + 1);
          }
        },
        onReset: () {
          ref.read(malaCountProvider.notifier).state = 0;

          // Reset in Firebase
          if (userId != null) {
            malaRepository.resetDailyCount(userId);
          }

          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Counter reset'),
              duration: Duration(milliseconds: 500),
            ),
          );
        },
      ),
    );
  }
}
