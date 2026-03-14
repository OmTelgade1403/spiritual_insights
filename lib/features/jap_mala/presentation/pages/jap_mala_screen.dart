import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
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
      backgroundColor: const Color(0xFFFFF8F0), // Soft cream background
      appBar: AppBar(
        title: const Text('🙏 Digital Jap Mala'),
        elevation: 0,
        backgroundColor: const Color(0xFFFFF8F0),
        foregroundColor: const Color(0xFF1A1A2E),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Navigator.pop(context),
        ),
        iconTheme: const IconThemeData(color: Color(0xFFD4724D)),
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
              content: Text('✅ Counter reset'),
              backgroundColor: Color(0xFFD4724D),
              duration: Duration(milliseconds: 800),
            ),
          );
        },
      ),
    );
  }
}
