import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:spiritual_insights/features/audio/presentation/pages/audio_player_screen.dart';

class AudioLibraryScreen extends ConsumerStatefulWidget {
  const AudioLibraryScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<AudioLibraryScreen> createState() => _AudioLibraryScreenState();
}

class _AudioLibraryScreenState extends ConsumerState<AudioLibraryScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  // Preloaded audio data
  static const Map<String, List<Map<String, String>>> audioData = {
    'Stotras': [
      {
        'title': 'Hanuman Chalisa',
        'duration': '13:45',
        'artist': 'Spiritual Chants'
      },
      {
        'title': 'Ganpati Atharvashirsha',
        'duration': '8:20',
        'artist': 'Vedic Chants'
      },
      {
        'title': 'Kalbhairav Ashtakam',
        'duration': '11:15',
        'artist': 'Spiritual Chants'
      },
      {
        'title': 'Ram Raksha Stotra',
        'duration': '14:30',
        'artist': 'Vedic Chants'
      },
      {
        'title': 'Shiv Tandav Stotram',
        'duration': '10:45',
        'artist': 'Spiritual Chants'
      },
    ],
    'Bhajans': [
      {
        'title': 'Achyutam Keshavam',
        'duration': '6:20',
        'artist': 'Classical Bhajans'
      },
      {
        'title': 'Payoji Maine Ram Ratan Dhan Payo',
        'duration': '7:15',
        'artist': 'Classical Bhajans'
      },
      {
        'title': 'Vaishnav Jan To',
        'duration': '5:45',
        'artist': 'Classical Bhajans'
      },
    ],
    'Mantras': [
      {
        'title': 'Gayatri Mantra',
        'duration': '4:32',
        'artist': 'Vedic Mantras'
      },
      {
        'title': 'Mahamrityunjaya Mantra',
        'duration': '5:20',
        'artist': 'Vedic Mantras'
      },
      {
        'title': 'Om Namah Shivaya',
        'duration': '3:45',
        'artist': 'Vedic Mantras'
      },
      {
        'title': 'Hare Krishna Mahamantra',
        'duration': '6:10',
        'artist': 'Devotional Mantras'
      },
    ],
    'Aarti': [
      {
        'title': 'Om Jai Jagdish Hare',
        'duration': '4:55',
        'artist': 'Traditional Aarti'
      },
      {
        'title': 'Jai Ganesh Deva',
        'duration': '5:20',
        'artist': 'Traditional Aarti'
      },
      {
        'title': 'Sukhkarta Dukhharta',
        'duration': '4:40',
        'artist': 'Traditional Aarti'
      },
    ],
  };

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF5E6),
      appBar: AppBar(
        title: const Text('🎵 Audio Library'),
        backgroundColor: const Color(0xFFFFF5E6),
        foregroundColor: const Color(0xFFFF6B6B),
        centerTitle: true,
        elevation: 0,
        bottom: TabBar(
          controller: _tabController,
          labelColor: const Color(0xFFFF6B6B),
          unselectedLabelColor: Colors.grey,
          indicatorColor: const Color(0xFFFF6B6B),
          tabs: const [
            Tab(text: 'Recently'),
            Tab(text: 'Stotras'),
            Tab(text: 'Bhajans'),
            Tab(text: 'Mantras'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // Recently Played
          _buildRecentlyPlayed(),
          // Stotras
          _buildCategoryList('Stotras'),
          // Bhajans
          _buildCategoryList('Bhajans'),
          // Mantras
          _buildCategoryList('Mantras'),
        ],
      ),
    );
  }

  Widget _buildRecentlyPlayed() {
    final recentlyPlayed = [
      {'title': 'Hanuman Chalisa', 'duration': '13:45'},
      {'title': 'Gayatri Mantra', 'duration': '4:32'},
      {'title': 'Om Namah Shivaya', 'duration': '3:45'},
      {'title': 'Jai Ganesh Deva', 'duration': '5:20'},
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: recentlyPlayed.length,
      itemBuilder: (context, index) {
        return _buildAudioTile(
          recentlyPlayed[index]['title']!,
          recentlyPlayed[index]['duration'] ?? '',
          isRecent: true,
        );
      },
    );
  }

  Widget _buildCategoryList(String category) {
    final songs = audioData[category] ?? [];

    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: songs.length,
      itemBuilder: (context, index) {
        return _buildAudioTile(
          songs[index]['title']!,
          songs[index]['duration']!,
        );
      },
    );
  }

  Widget _buildAudioTile(String title, String duration,
      {bool isRecent = false}) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => AudioPlayerScreen(
              trackId: title,
              title: title,
            ),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isRecent
              ? const Color(0xFFFF6B6B).withValues(alpha: 0.1)
              : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isRecent
                ? const Color(0xFFFF6B6B).withValues(alpha: 0.2)
                : Colors.grey.withValues(alpha: 0.1),
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFFF6B6B), Color(0xFFFFB366)],
                ),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Center(
                child: Icon(Icons.music_note, color: Colors.white),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFFF6B6B),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Spiritual Chants • $duration',
                    style: const TextStyle(
                      fontSize: 11,
                      color: Colors.grey,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            IconButton(
              icon: const Icon(Icons.play_circle, color: Color(0xFFFF6B6B)),
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => AudioPlayerScreen(
                      trackId: title,
                      title: title,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
