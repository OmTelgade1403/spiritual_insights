import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:spiritual_insights/config/theme_config.dart';
import 'package:spiritual_insights/core/providers/daily_streak_provider.dart';
import '../widgets/feature_card.dart';
import '../widgets/daily_quote_card.dart';
import '../widgets/daily_streak_card.dart';
import '../widgets/app_drawer.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: AppTheme.backgroundColor,
        title: const Text(
          'Spiritual Insights',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: AppTheme.primaryColor,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings, color: AppTheme.primaryColor),
            onPressed: () => Navigator.pushNamed(context, '/settings'),
          ),
        ],
      ),
      drawer: const AppDrawer(),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Daily Streak Card
              DailyStreakCard(
                onCompleteTap: () async {
                  await ref
                      .read(dailyStreakStateProvider.notifier)
                      .completeDaily(pointsEarned: 50);

                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('🎉 Great job! You earned 50 points!'),
                        duration: Duration(seconds: 2),
                      ),
                    );
                  }
                },
              ),
              const SizedBox(height: 24),

              // Daily Quote Card
              const DailyQuoteCard(),
              const SizedBox(height: 24),

              // Features Section
              Text(
                'Features',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 16),

              // Feature Grid
              GridView.count(
                crossAxisCount: 2,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  FeatureCard(
                    title: 'Jap Mala',
                    icon: Icons.favorite,
                    color: const Color(0xFF8B5D96),
                    onTap: () => Navigator.pushNamed(context, '/jap_mala'),
                  ),
                  FeatureCard(
                    title: 'AI Guide',
                    icon: Icons.smart_toy,
                    color: const Color(0xFFE8B4D0),
                    onTap: () => Navigator.pushNamed(context, '/ai_guide'),
                  ),
                  FeatureCard(
                    title: 'Kids Zone',
                    icon: Icons.child_care,
                    color: const Color(0xFFFF6B6B),
                    onTap: () => Navigator.pushNamed(context, '/kids_zone'),
                  ),
                  FeatureCard(
                    title: 'Audio',
                    icon: Icons.music_note,
                    color: const Color(0xFF4ECDC4),
                    onTap: () => Navigator.pushNamed(context, '/audio'),
                  ),
                  FeatureCard(
                    title: 'Videos',
                    icon: Icons.play_circle_filled,
                    color: const Color(0xFFFFE66D),
                    onTap: () => Navigator.pushNamed(context, '/videos'),
                  ),
                  FeatureCard(
                    title: 'Books',
                    icon: Icons.library_books,
                    color: const Color(0xFF95E1D3),
                    onTap: () => Navigator.pushNamed(context, '/books'),
                  ),
                ],
              ),
              const SizedBox(height: 32),

              // Inspirational text
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppTheme.primaryColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '✨ Daily Inspiration',
                      style: Theme.of(context)
                          .textTheme
                          .headlineSmall
                          ?.copyWith(color: AppTheme.primaryColor),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Start your day with mindfulness and spiritual practice. Let these tools guide you towards inner peace and wisdom.',
                      style: TextStyle(
                        fontSize: 14,
                        color: AppTheme.lightText,
                        height: 1.6,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
