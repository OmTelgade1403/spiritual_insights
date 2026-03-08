import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:spiritual_insights/config/theme_config.dart';

class AudioScreen extends ConsumerWidget {
  const AudioScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categories = ['Bhajans', 'Mantras', 'Aarti', 'Meditation'];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Audio Library'),
        elevation: 0,
        backgroundColor: AppTheme.backgroundColor,
        foregroundColor: AppTheme.darkText,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '🎵 Audio Collections',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 16),
              GridView.count(
                crossAxisCount: 2,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                children: List.generate(
                  categories.length,
                  (index) => _buildAudioCategoryCard(
                    categories[index],
                    _getCategoryIcon(index),
                    _getCategoryColor(index),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Text(
                '🎧 Featured Tracks',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 12),
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: 5,
                itemBuilder: (context, index) {
                  return _buildAudioTile(
                    'Ancient Mantra ${index + 1}',
                    'Artist Name',
                    '4:32',
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAudioCategoryCard(String name, IconData icon, Color color) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [color, color.withValues(alpha: 0.6)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.3),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 48, color: Colors.white),
          const SizedBox(height: 12),
          Text(
            name,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAudioTile(String title, String artist, String duration) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppTheme.surfaceColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE0E0E0)),
      ),
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: AppTheme.primaryColor,
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.music_note, color: Colors.white),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
                Text(
                  artist,
                  style: const TextStyle(
                    color: AppTheme.lightText,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          Text(
            duration,
            style: const TextStyle(color: AppTheme.lightText, fontSize: 12),
          ),
          const SizedBox(width: 12),
          const Icon(Icons.play_circle_filled, color: AppTheme.primaryColor),
        ],
      ),
    );
  }

  IconData _getCategoryIcon(int index) {
    const icons = [
      Icons.music_note,
      Icons.auto_awesome,
      Icons.favorite,
      Icons.self_improvement,
    ];
    return icons[index];
  }

  Color _getCategoryColor(int index) {
    const colors = [
      Color(0xFF8B5D96),
      Color(0xFFFFC966),
      Color(0xFFE8B4D0),
      Color(0xFF4ECDC4),
    ];
    return colors[index];
  }
}
