import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/audio_track.dart';
import '../controllers/audio_controller.dart';
import '../widgets/mini_player.dart';

class AudioHomeScreen extends ConsumerWidget {
  const AudioHomeScreen({Key? key}) : super(key: key);

  static const Color primaryColor = Color(0xFF1ABC9C);
  static const Color secondaryColor = Color(0xFFFF6B6B);
  static const Color tertiaryColor = Color(0xFFFFA500);
  static const Color quaternaryColor = Color(0xFFFFD700);
  static const Color creamBg = Color(0xFFFAF7F2);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: creamBg,
      appBar: AppBar(
        title: const Text('🎵 Spiritual Audio',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: primaryColor,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.alarm),
            onPressed: () {
              // Navigate to alarm settings
            },
          ),
        ],
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(
                  left: 16.0,
                  right: 16.0,
                  top: 16.0,
                  bottom: 90.0), // Padding for mini player
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionTitle('Recently Played'),
                  _buildHorizontalList(ref),

                  const SizedBox(height: 24),

                  _buildSectionTitle('Recommended Chants'),
                  _buildHorizontalList(ref),

                  const SizedBox(height: 24),
                  _buildSectionTitle('Categories'),
                  _buildCategoryGrid(),
                ],
              ),
            ),
          ),

          // Mini Player Layered on top
          const Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: MiniPlayer(),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Color(0xFF1A1A2E),
        ),
      ),
    );
  }

  Widget _buildHorizontalList(WidgetRef ref) {
    // MOCK DATA for now, replace with Hive locally requested data
    final mockTracks = [
      AudioTrack(
          id: '1',
          title: 'Hanuman Chalisa',
          artist: 'Gulshan Kumar',
          category: 'Stotras & Chants',
          url: 'https://example.com/audio1.mp3',
          artUri: 'https://example.com/art1.jpg'),
      AudioTrack(
          id: '2',
          title: 'Achyutam Keshavam',
          artist: 'Vikram',
          category: 'Bhajans',
          url: 'https://example.com/audio2.mp3',
          artUri: 'https://example.com/art2.jpg'),
    ];

    return SizedBox(
      height: 140,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: mockTracks.length,
        itemBuilder: (context, index) {
          final track = mockTracks[index];
          final colors = [
            [primaryColor, secondaryColor],
            [tertiaryColor, secondaryColor],
            [quaternaryColor, primaryColor],
          ];
          final cardColors = colors[index % colors.length];

          return GestureDetector(
            onTap: () {
              ref.read(audioControllerProvider.notifier).playTrack(track);
            },
            child: Container(
              width: 130,
              margin: const EdgeInsets.only(right: 12),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    cardColors[0].withValues(alpha: 0.8),
                    cardColors[1].withValues(alpha: 0.6),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: cardColors[0].withValues(alpha: 0.2),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.music_note_rounded,
                      color: Colors.white, size: 44),
                  const SizedBox(height: 10),
                  Text(
                    track.title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                      color: Colors.white,
                    ),
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    track.artist,
                    style: TextStyle(
                      fontSize: 10,
                      color: Colors.white.withValues(alpha: 0.8),
                      fontWeight: FontWeight.w500,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildCategoryGrid() {
    final categories = [
      ('Stotras & Chants', '🕉️', primaryColor, secondaryColor),
      ('Bhajans', '❤️', tertiaryColor, primaryColor),
      ('Marathi Abhang', '🎵', secondaryColor, quaternaryColor),
      ('Mantras', '✨', quaternaryColor, tertiaryColor),
      ('Aarti', '🔥', primaryColor, tertiaryColor),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 1.2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: categories.length,
      itemBuilder: (context, index) {
        final (name, emoji, color1, color2) = categories[index];
        return Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                color1.withValues(alpha: 0.85),
                color2.withValues(alpha: 0.7),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(
                color: color1.withValues(alpha: 0.25),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () {
                // Navigate to category
              },
              borderRadius: BorderRadius.circular(14),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(emoji, style: const TextStyle(fontSize: 36)),
                  const SizedBox(height: 8),
                  Text(
                    name,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
          url: 'https://example.com/audio2.mp3',
          artUri: 'https://example.com/art2.jpg'),
    ];

    return SizedBox(
      height: 140,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: mockTracks.length,
        itemBuilder: (context, index) {
          final track = mockTracks[index];
          return GestureDetector(
            onTap: () {
              ref.read(audioControllerProvider.notifier).playTrack(track);
            },
            child: Container(
              width: 120,
              margin: const EdgeInsets.only(right: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 8,
                      offset: const Offset(0, 4)),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.music_note, color: saffronLight, size: 40),
                  const SizedBox(height: 8),
                  Text(
                    track.title,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 13),
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildCategoryGrid() {
    final categories = [
      'Stotras & Chants',
      'Bhajans',
      'Marathi Abhang',
      'Mantras',
      'Aarti'
    ];
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 2.5,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: categories.length,
      itemBuilder: (context, index) {
        return Container(
          decoration: BoxDecoration(
            gradient: const LinearGradient(colors: [saffronLight, saffronDark]),
            borderRadius: BorderRadius.circular(8),
            boxShadow: [
              BoxShadow(
                  color: saffronDark.withValues(alpha: 0.3),
                  blurRadius: 4,
                  offset: const Offset(0, 2)),
            ],
          ),
          alignment: Alignment.center,
          child: Text(
            categories[index],
            textAlign: TextAlign.center,
            style: const TextStyle(
                color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
          ),
        );
      },
    );
  }
}
