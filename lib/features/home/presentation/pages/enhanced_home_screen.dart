import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:spiritual_insights/core/providers/jap_providers.dart';
import 'package:spiritual_insights/core/providers/firebase_providers.dart';
import 'package:spiritual_insights/services/api_service.dart';

class EnhancedHomeScreen extends ConsumerStatefulWidget {
  const EnhancedHomeScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<EnhancedHomeScreen> createState() => _EnhancedHomeScreenState();
}

class _EnhancedHomeScreenState extends ConsumerState<EnhancedHomeScreen> {
  int _selectedIndex = 0;
  String _selectedAudioCategory = 'All';
  String _selectedVideoCategory = 'All';

  final List<String> _audioCategories = [
    'All',
    'Mantras',
    'Bhajans',
    'Meditation',
    'Chanting',
    'Teachings'
  ];

  final List<String> _videoCategories = [
    'All',
    'Stories',
    'Yoga',
    'Meditation',
    'Teachings',
    'Rituals'
  ];

  @override
  Widget build(BuildContext context) {
    final userId = ref.watch(currentUserIdProvider);

    return Scaffold(
      backgroundColor: const Color(0xFFFFF8F0),
      body: userId == null
          ? _buildLoginPrompt()
          : _selectedIndex == 0
              ? _buildHomeTab(userId)
              : _selectedIndex == 1
                  ? _buildAudioTab()
                  : _selectedIndex == 2
                      ? _buildVideoTab()
                      : _buildProfileTab(userId),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildLoginPrompt() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.login, size: 64, color: Color(0xFFD4724D)),
          const SizedBox(height: 16),
          const Text(
            'Please log in to continue',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1A1A2E),
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () => Navigator.pushNamed(context, '/login'),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFD4724D),
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text(
              'Login / Sign Up',
              style:
                  TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHomeTab(String userId) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),

            // Header
            const Text(
              '🙏 Spiritual Insights',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w800,
                color: Color(0xFF1A1A2E),
              ),
            ),
            const Text(
              'Your daily devotional practice',
              style: TextStyle(
                fontSize: 13,
                color: Color(0xFF5A5A5A),
              ),
            ),
            const SizedBox(height: 24),

            // Today's JAP Progress
            _buildTodayJapCard(userId),
            const SizedBox(height: 20),

            // JAP Summary Statistics
            _buildJapSummary(userId),
            const SizedBox(height: 24),

            // Weekly Chart
            _buildWeeklyChart(userId),
            const SizedBox(height: 24),

            // Quick Actions
            _buildQuickActions(userId),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildTodayJapCard(String userId) {
    return ref.watch(todayJapStatsProvider(userId)).when(
          data: (stats) {
            final count = stats?.japCount ?? 0;
            final goal = stats?.dailyGoal ?? 108;
            final progress = (count / goal).clamp(0.0, 1.0);

            return Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    const Color(0xFFF5E6D3).withValues(alpha: 0.8),
                    const Color(0xFFFFE5CC).withValues(alpha: 0.5),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: const Color(0xFFD4724D).withValues(alpha: 0.2),
                  width: 1,
                ),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFD4724D).withValues(alpha: 0.1),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        '📿 Today\'s JAP Progress',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF1A1A2E),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color:
                              const Color(0xFFD4724D).withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          '$count / $goal',
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFFD4724D),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: LinearProgressIndicator(
                      value: progress,
                      minHeight: 12,
                      backgroundColor:
                          const Color(0xFFE8D4C0).withValues(alpha: 0.5),
                      valueColor: const AlwaysStoppedAnimation<Color>(
                        Color(0xFFD4724D),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    '${(progress * 100).toStringAsFixed(0)}% Complete - ${stats?.remainingCount ?? goal} beads remaining',
                    style: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFF5A5A5A),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          icon: const Icon(Icons.add_rounded),
                          label: const Text('+1 Count'),
                          onPressed: () async {
                            await ref
                                .read(incrementJapProvider(userId).future)
                                .then((_) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('✅ JAP count updated!'),
                                  backgroundColor: Color(0xFFD4724D),
                                ),
                              );
                            });
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFD4724D),
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton.icon(
                          icon: const Icon(Icons.refresh_rounded),
                          label: const Text('Reset'),
                          onPressed: () async {
                            await ref
                                .read(resetJapProvider(userId).future)
                                .then((_) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('🔄 Count reset'),
                                  backgroundColor: Color(0xFF5A5A5A),
                                ),
                              );
                            });
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.grey,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
          loading: () => Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  const Color(0xFFF5E6D3).withValues(alpha: 0.8),
                  const Color(0xFFFFE5CC).withValues(alpha: 0.5),
                ],
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Center(
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(Color(0xFFD4724D)),
              ),
            ),
          ),
          error: (err, stack) => Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.red.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text('Error: $err'),
          ),
        );
  }

  Widget _buildJapSummary(String userId) {
    return ref.watch(japSummaryProvider(userId)).when(
          data: (summary) {
            return Row(
              children: [
                Expanded(
                  child: _buildSummaryCard(
                    '🔥 Streak',
                    '${summary.streak.toInt()} days',
                    const Color(0xFFD4724D),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildSummaryCard(
                    '📊 This Week',
                    '${summary.weekCount}',
                    const Color(0xFF7DD3C0),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildSummaryCard(
                    '📈 This Month',
                    '${summary.monthCount}',
                    const Color(0xFFFFA500),
                  ),
                ),
              ],
            );
          },
          loading: () => Row(
            children: [
              Expanded(
                child: _buildSummaryCard(
                    'Loading', '...', Color(0xFFD4724D).withValues(alpha: 0.3)),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildSummaryCard(
                    'Loading', '...', Color(0xFF7DD3C0).withValues(alpha: 0.3)),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildSummaryCard(
                    'Loading', '...', Color(0xFFFFA500).withValues(alpha: 0.3)),
              ),
            ],
          ),
          error: (err, stack) => Text('Error: $err'),
        );
  }

  Widget _buildSummaryCard(String label, String value, Color color) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            color.withValues(alpha: 0.1),
            color.withValues(alpha: 0.05),
          ],
        ),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: color.withValues(alpha: 0.2),
          width: 1,
        ),
      ),
      child: Column(
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: Color(0xFF5A5A5A),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWeeklyChart(String userId) {
    return ref.watch(japSummaryProvider(userId)).when(
          data: (summary) {
            return Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: const Color(0xFFD4724D).withValues(alpha: 0.1),
                  width: 1,
                ),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF000000).withValues(alpha: 0.04),
                    blurRadius: 8,
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    '📊 This Week',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF1A1A2E),
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    height: 100,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: summary.weeklyStats.map((stat) {
                        final percentage = (stat.count / 108).clamp(0.0, 1.0);
                        final dayName = [
                          'Mon',
                          'Tue',
                          'Wed',
                          'Thu',
                          'Fri',
                          'Sat',
                          'Sun'
                        ][stat.date.weekday - 1];

                        return Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Container(
                              width: 24,
                              height: 80 * percentage,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    const Color(0xFFD4724D)
                                        .withValues(alpha: 0.8),
                                    const Color(0xFFFF9369)
                                        .withValues(alpha: 0.6),
                                  ],
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                ),
                                borderRadius: const BorderRadius.only(
                                  topLeft: Radius.circular(6),
                                  topRight: Radius.circular(6),
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              dayName,
                              style: const TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF5A5A5A),
                              ),
                            ),
                          ],
                        );
                      }).toList(),
                    ),
                  ),
                ],
              ),
            );
          },
          loading: () => Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Center(
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(Color(0xFFD4724D)),
              ),
            ),
          ),
          error: (err, stack) => Text('Error: $err'),
        );
  }

  Widget _buildQuickActions(String userId) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Quick Actions',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w800,
            color: Color(0xFF1A1A2E),
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _buildActionButton(
                icon: Icons.music_note_rounded,
                label: 'Audio',
                color: const Color(0xFF7DD3C0),
                onTap: () => setState(() => _selectedIndex = 1),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildActionButton(
                icon: Icons.videocam_rounded,
                label: 'Videos',
                color: const Color(0xFFD4724D),
                onTap: () => setState(() => _selectedIndex = 2),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildActionButton(
                icon: Icons.book_rounded,
                label: 'Books',
                color: const Color(0xFFFFA500),
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('📖 Coming soon!')),
                  );
                },
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              color.withValues(alpha: 0.15),
              color.withValues(alpha: 0.08),
            ],
          ),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: color.withValues(alpha: 0.2),
            width: 1,
          ),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(height: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAudioTab() {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            const Text(
              '🎵 Devotional Audio',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: Color(0xFF1A1A2E),
              ),
            ),
            const SizedBox(height: 16),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: _audioCategories.map((category) {
                  final isSelected = _selectedAudioCategory == category;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: FilterChip(
                      label: Text(category),
                      selected: isSelected,
                      onSelected: (selected) {
                        setState(() => _selectedAudioCategory = category);
                      },
                      backgroundColor: Colors.white,
                      selectedColor: const Color(0xFFD4724D),
                      labelStyle: TextStyle(
                        color:
                            isSelected ? Colors.white : const Color(0xFF1A1A2E),
                        fontWeight: FontWeight.w700,
                      ),
                      side: BorderSide(
                        color: isSelected
                            ? const Color(0xFFD4724D)
                            : const Color(0xFFD4724D).withValues(alpha: 0.2),
                        width: 1.5,
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 20),
            FutureBuilder<List<DevotionalAudio>>(
              future: ApiService.fetchDevotionalAudio(query: ''),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (!snapshot.hasData) {
                  return const Center(child: Text('No audio found'));
                }
                final audios = _selectedAudioCategory == 'All'
                    ? snapshot.data!
                    : snapshot.data!
                        .where((audio) => audio.category
                            .toLowerCase()
                            .contains(_selectedAudioCategory.toLowerCase()))
                        .toList();

                return ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: audios.length,
                  itemBuilder: (context, index) {
                    final audio = audios[index];
                    return _buildAudioCard(audio);
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAudioCard(DevotionalAudio audio) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            const Color(0xFFFFF8F0),
            const Color(0xFFFFE5CC).withValues(alpha: 0.3),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: const Color(0xFFD4724D).withValues(alpha: 0.15),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFFD4724D), Color(0xFFFF9369)],
              ),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.music_note, color: Colors.white),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  audio.title,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF1A1A2E),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  audio.artist,
                  style: const TextStyle(
                    fontSize: 11,
                    color: Color(0xFF5A5A5A),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${audio.duration.inMinutes}:${(audio.duration.inSeconds % 60).toString().padLeft(2, '0')}',
                  style: const TextStyle(
                    fontSize: 10,
                    color: Color(0xFFD4724D),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.play_circle, color: Color(0xFF7DD3C0)),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('▶️ Playing: ${audio.title}')),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildVideoTab() {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            const Text(
              '📹 Devotional Videos',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: Color(0xFF1A1A2E),
              ),
            ),
            const SizedBox(height: 16),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: _videoCategories.map((category) {
                  final isSelected = _selectedVideoCategory == category;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: FilterChip(
                      label: Text(category),
                      selected: isSelected,
                      onSelected: (selected) {
                        setState(() => _selectedVideoCategory = category);
                      },
                      backgroundColor: Colors.white,
                      selectedColor: const Color(0xFFD4724D),
                      labelStyle: TextStyle(
                        color:
                            isSelected ? Colors.white : const Color(0xFF1A1A2E),
                        fontWeight: FontWeight.w700,
                      ),
                      side: BorderSide(
                        color: isSelected
                            ? const Color(0xFFD4724D)
                            : const Color(0xFFD4724D).withValues(alpha: 0.2),
                        width: 1.5,
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 20),
            FutureBuilder<List<DevotionalVideo>>(
              future: ApiService.fetchDevotionalVideos(query: ''),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (!snapshot.hasData) {
                  return const Center(child: Text('No videos found'));
                }
                final videos = _selectedVideoCategory == 'All'
                    ? snapshot.data!
                    : snapshot.data!
                        .where((video) => video.category
                            .toLowerCase()
                            .contains(_selectedVideoCategory.toLowerCase()))
                        .toList();

                return ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: videos.length,
                  itemBuilder: (context, index) {
                    final video = videos[index];
                    return _buildVideoCardItem(video);
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVideoCardItem(DevotionalVideo video) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, '/video_player', arguments: video);
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              const Color(0xFFFFF8F0),
              const Color(0xFFFFE5CC).withValues(alpha: 0.3),
            ],
          ),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: const Color(0xFFD4724D).withValues(alpha: 0.15),
            width: 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFD4724D), Color(0xFF7DD3C0)],
                ),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(14),
                  bottomLeft: Radius.circular(14),
                ),
              ),
              child:
                  const Icon(Icons.play_circle, color: Colors.white, size: 40),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      video.title,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF1A1A2E),
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      video.channel,
                      style: const TextStyle(
                        fontSize: 11,
                        color: Color(0xFF5A5A5A),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '👀 ${video.views ~/ 1000}K • ${video.duration.inMinutes}:${(video.duration.inSeconds % 60).toString().padLeft(2, '0')}',
                      style: const TextStyle(
                        fontSize: 10,
                        color: Color(0xFFD4724D),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 8),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileTab(String userId) {
    return Center(
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.account_circle,
                size: 80, color: Color(0xFFD4724D)),
            const SizedBox(height: 16),
            const Text(
              'Profile',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w800,
                color: Color(0xFF1A1A2E),
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/profile'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFD4724D),
                padding: const EdgeInsets.symmetric(
                  horizontal: 32,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'View Profile',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomNav() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(
            color: const Color(0xFFD4724D).withValues(alpha: 0.1),
            width: 1,
          ),
        ),
      ),
      child: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        backgroundColor: Colors.transparent,
        elevation: 0,
        items: [
          BottomNavigationBarItem(
            icon: Icon(
              Icons.home_rounded,
              color: _selectedIndex == 0
                  ? const Color(0xFFD4724D)
                  : const Color(0xFF9A9A9A),
            ),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.music_note_rounded,
              color: _selectedIndex == 1
                  ? const Color(0xFFD4724D)
                  : const Color(0xFF9A9A9A),
            ),
            label: 'Audio',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.videocam_rounded,
              color: _selectedIndex == 2
                  ? const Color(0xFFD4724D)
                  : const Color(0xFF9A9A9A),
            ),
            label: 'Videos',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.person_rounded,
              color: _selectedIndex == 3
                  ? const Color(0xFFD4724D)
                  : const Color(0xFF9A9A9A),
            ),
            label: 'Profile',
          ),
        ],
        selectedItemColor: const Color(0xFFD4724D),
        unselectedItemColor: const Color(0xFF9A9A9A),
        selectedLabelStyle:
            const TextStyle(fontWeight: FontWeight.w700, fontSize: 12),
        unselectedLabelStyle:
            const TextStyle(fontWeight: FontWeight.w400, fontSize: 12),
        type: BottomNavigationBarType.fixed,
      ),
    );
  }
}
