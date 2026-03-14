import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:spiritual_insights/config/theme_config.dart';
import 'package:spiritual_insights/services/api_service.dart';
import 'package:spiritual_insights/core/routing/app_routes.dart';
import 'package:spiritual_insights/features/auth/presentation/providers/auth_provider.dart';

class HomeScreenImproved extends ConsumerStatefulWidget {
  const HomeScreenImproved({Key? key}) : super(key: key);

  @override
  ConsumerState<HomeScreenImproved> createState() => _HomeScreenImprovedState();
}

class _HomeScreenImprovedState extends ConsumerState<HomeScreenImproved>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  int _selectedIndex = 0;

  // Daily quotes from scriptures
  final List<Map<String, String>> _dailyQuotes = [
    {
      'quote':
          '"Yoga is the practice which leads to a state where thought ceases."',
      'source': '- Yoga Sutras',
      'emoji': '🧘'
    },
    {
      'quote': '"Devotion is not an escape, but an embrace of life."',
      'source': '- Bhagavad Gita',
      'emoji': '❤️'
    },
    {
      'quote': '"Where there is compassion, God is present."',
      'source': '- Ramayan',
      'emoji': '🙏'
    },
    {
      'quote': '"The mind is the creator of everything."',
      'source': '- Mahabharat',
      'emoji': '✨'
    },
  ];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;

    return Scaffold(
      backgroundColor: const Color(0xFFFFF8F0), // Soft cream background
      body: _buildBody(isMobile),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildBody(bool isMobile) {
    switch (_selectedIndex) {
      case 0:
        return _buildHomeTab(isMobile);
      case 1:
        return _buildExploreTab();
      case 2:
        return _buildProfileTab();
      default:
        return _buildHomeTab(isMobile);
    }
  }

  // HOME TAB
  Widget _buildHomeTab(bool isMobile) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(
              horizontal: isMobile ? 16 : 24, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header with notification
              _buildHeader(),
              const SizedBox(height: 24),

              // Daily Jap Progress Card
              _buildDailyJapCard(),
              const SizedBox(height: 20),

              // Daily Quote Card
              _buildDailyQuoteCard(),
              const SizedBox(height: 24),

              // Features Section
              _buildFeaturesTitle(),
              const SizedBox(height: 12),
              _buildFeatureGrid(isMobile),
              const SizedBox(height: 24),

              // Sacred Books Section
              _buildSacredBooksSection(),
              const SizedBox(height: 24),

              // Popular Content Section
              _buildPopularAudioSection(),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  // HEADER WITH NOTIFICATION
  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Spiritual Insights',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w800,
                color: Color(0xFF1A1A2E),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              '🙏 Begin your day with devotion',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: AppTheme.lightText,
              ),
            ),
          ],
        ),
        GestureDetector(
          onTap: () {
            // Show notifications dialog
            _showNotificationsPanel();
          },
          child: Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [
                  const Color(0xFFFFB366).withValues(alpha: 0.2),
                  const Color(0xFFFF9999).withValues(alpha: 0.2),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            padding: const EdgeInsets.all(12),
            child: const Icon(
              Icons.notifications_none_rounded,
              color: Color(0xFFD4724D),
              size: 24,
            ),
          ),
        ),
      ],
    );
  }

  // DAILY JAP PROGRESS CARD - SPIRITUAL JOURNEY
  Widget _buildDailyJapCard() {
    return Consumer(
      builder: (context, ref, child) {
        final japCount = 42; // Mock value - replace with actual from DB
        final totalBeads = 108;
        final progress = japCount / totalBeads;
        final streak = 15; // Mock value

        // Daily mantras for inspiration
        final mantras = [
          '🕉️ OM - The sound of the universe',
          '❤️ GOVIND BOLO - Call upon the divine',
          '✨ SHANTI - Peace within yourself',
          '🔥 ASHIRWAD - Blessings for all',
          '💫 Krishna - Divine love eternal',
        ];

        final todayMantra = mantras[DateTime.now().day % mantras.length];

        return GestureDetector(
          onTap: () => Navigator.pushNamed(context, '/jap_mala'),
          child: Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  const Color(0xFF1ABC9C).withValues(alpha: 0.12),
                  const Color(0xFFFF6B6B).withValues(alpha: 0.08),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: const Color(0xFF1ABC9C).withValues(alpha: 0.25),
                width: 1.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF1ABC9C).withValues(alpha: 0.12),
                  blurRadius: 16,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header with title and mantra badge
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          '🧘 Spiritual Journey',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF1A1A2E),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Today\'s practice session',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFF1ABC9C).withValues(alpha: 0.8),
                          ),
                        ),
                      ],
                    ),
                    // Streak Badge
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFFFF6B6B), Color(0xFFFFA500)],
                        ),
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                            color:
                                const Color(0xFFFF6B6B).withValues(alpha: 0.2),
                            blurRadius: 8,
                          ),
                        ],
                      ),
                      child: Text(
                        '🔥 $streak Day Streak',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // Daily Mantra
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1ABC9C).withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: const Color(0xFF1ABC9C).withValues(alpha: 0.2),
                      width: 1,
                    ),
                  ),
                  child: Text(
                    todayMantra,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF1A1A2E),
                      height: 1.5,
                    ),
                  ),
                ),
                const SizedBox(height: 18),

                // Progress Circle & Count
                Row(
                  children: [
                    // Circular Progress
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          colors: [
                            const Color(0xFF1ABC9C).withValues(alpha: 0.2),
                            const Color(0xFFFF6B6B).withValues(alpha: 0.1),
                          ],
                        ),
                      ),
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          SizedBox(
                            width: 80,
                            height: 80,
                            child: CircularProgressIndicator(
                              value: progress,
                              strokeWidth: 6,
                              backgroundColor:
                                  Colors.grey.withValues(alpha: 0.2),
                              valueColor: const AlwaysStoppedAnimation<Color>(
                                Color(0xFF1ABC9C),
                              ),
                            ),
                          ),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                japCount.toString(),
                                style: const TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.w800,
                                  color: Color(0xFF1ABC9C),
                                ),
                              ),
                              Text(
                                '/$totalBeads',
                                style: const TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF5A5A5A),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 20),

                    // Info Section
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${(progress * 100).toStringAsFixed(0)}%',
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF1A1A2E),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Complete today',
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: Color(0xFF5A5A5A),
                            ),
                          ),
                          const SizedBox(height: 12),

                          // Mini Badges
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFFFD700)
                                      .withValues(alpha: 0.15),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: const Text(
                                  '⭐ 39 remaining',
                                  style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xFFFFD700),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),

                // Meditation Prompt & CTA
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFF6B6B).withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: const Color(0xFFFF6B6B).withValues(alpha: 0.2),
                      width: 1,
                    ),
                  ),
                  child: const Row(
                    children: [
                      Text(
                        '💭',
                        style: TextStyle(fontSize: 18),
                      ),
                      SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Take a moment for mindfulness',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF1A1A2E),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // Action Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => Navigator.pushNamed(context, '/jap_mala'),
                    style: ElevatedButton.styleFrom(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF1ABC9C), Color(0xFFFF6B6B)],
                      ),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      elevation: 2,
                    ),
                    child: const Text(
                      'Continue JAP 📿',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // DAILY QUOTE CARD
  Widget _buildDailyQuoteCard() {
    final today = DateTime.now();
    final quoteIndex = today.day % _dailyQuotes.length;
    final quote = _dailyQuotes[quoteIndex];

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            const Color(0xFFE8F0FF).withValues(alpha: 0.6),
            const Color(0xFFFAE8FF).withValues(alpha: 0.6),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFFB8A8E8).withValues(alpha: 0.3),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFB8A8E8).withValues(alpha: 0.06),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            quote['emoji'] ?? '✨',
            style: const TextStyle(fontSize: 28),
          ),
          const SizedBox(height: 12),
          Text(
            quote['quote'] ?? '',
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1A1A2E),
              height: 1.6,
              fontStyle: FontStyle.italic,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            quote['source'] ?? '',
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: Color(0xFF5A5A5A),
            ),
          ),
        ],
      ),
    );
  }

  // FEATURES TITLE
  Widget _buildFeaturesTitle() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text(
          'Devotional Features',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: Color(0xFF1A1A2E),
          ),
        ),
        Text(
          'Explore all',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: const Color(0xFFD4724D).withValues(alpha: 0.7),
          ),
        ),
      ],
    );
  }

  // FEATURE GRID
  Widget _buildFeatureGrid(bool isMobile) {
    final features = [
      {
        'title': 'Jap Mala',
        'icon': '📿',
        'color': const Color(0xFFF0E6D2),
        'accentColor': const Color(0xFFD4A574),
        'route': '/jap_mala'
      },
      {
        'title': 'Kids Zone',
        'icon': '🎨',
        'color': const Color(0xFFFFE5E5),
        'accentColor': const Color(0xFFFF9999),
        'route': '/kids_zone'
      },
      {
        'title': 'Audio',
        'icon': '🎵',
        'color': const Color(0xFFE8F4F8),
        'accentColor': const Color(0xFF7DD3C0),
        'route': '/search_audio'
      },
      {
        'title': 'Videos',
        'icon': '🎬',
        'color': const Color(0xFFFFF0E6),
        'accentColor': const Color(0xFFFFB366),
        'route': '/search_videos'
      },
    ];

    return GridView.count(
      crossAxisCount: isMobile ? 2 : 4,
      mainAxisSpacing: 14,
      crossAxisSpacing: 14,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      childAspectRatio: isMobile ? 1.1 : 1.0,
      children: features.map((feature) {
        return GestureDetector(
          onTap: () => Navigator.pushNamed(context, feature['route'] as String),
          child: Container(
            decoration: BoxDecoration(
              color: feature['color'] as Color,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: (feature['accentColor'] as Color).withValues(alpha: 0.2),
                width: 1.5,
              ),
              boxShadow: [
                BoxShadow(
                  color:
                      (feature['accentColor'] as Color).withValues(alpha: 0.08),
                  blurRadius: 10,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  feature['icon'] as String,
                  style: const TextStyle(fontSize: 40),
                ),
                const SizedBox(height: 10),
                Text(
                  feature['title'] as String,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: feature['accentColor'] as Color,
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  // SACRED BOOKS SECTION
  Widget _buildSacredBooksSection() {
    final books = [
      {'title': 'Bhagavad Gita', 'emoji': '📖', 'color': Color(0xFFE8F0FF)},
      {'title': 'Ramayan', 'emoji': '📜', 'color': Color(0xFFFFE8E8)},
      {'title': 'Mahabharat', 'emoji': '📕', 'color': Color(0xFFE8FFF4)},
      {'title': 'Upanishads', 'emoji': '📗', 'color': Color(0xFFFFF8E8)},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Sacred Books',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w800,
            color: Color(0xFF1A1A2E),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 100,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: books.length,
            itemBuilder: (context, index) {
              final book = books[index];
              return Container(
                width: 90,
                margin: const EdgeInsets.only(right: 10),
                decoration: BoxDecoration(
                  color: book['color'] as Color,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: const Color(0xFFD4724D).withValues(alpha: 0.1),
                    width: 1,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF000000).withValues(alpha: 0.04),
                      blurRadius: 6,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(book['emoji'] as String,
                        style: const TextStyle(fontSize: 28)),
                    const SizedBox(height: 6),
                    Text(
                      book['title'] as String,
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF1A1A2E),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  // POPULAR AUDIO SECTION
  Widget _buildPopularAudioSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Popular Mantras',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w800,
            color: Color(0xFF1A1A2E),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 140,
          child: FutureBuilder<List<DevotionalAudio>>(
            future: ApiService.fetchDevotionalAudio(query: ''),
            builder: (context, snapshot) {
              if (!snapshot.hasData) {
                return const Center(child: CircularProgressIndicator());
              }
              return ListView(
                scrollDirection: Axis.horizontal,
                children: snapshot.data!.take(4).map((audio) {
                  return Container(
                    width: 120,
                    margin: const EdgeInsets.only(right: 12),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          const Color(0xFFE8D4C0).withValues(alpha: 0.7),
                          const Color(0xFFFFE5CC).withValues(alpha: 0.5),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: const Color(0xFFD4724D).withValues(alpha: 0.2),
                        width: 1,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color:
                              const Color(0xFFD4724D).withValues(alpha: 0.06),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.music_note,
                            color: Color(0xFFD4724D), size: 32),
                        const SizedBox(height: 8),
                        Text(
                          audio.title,
                          style: const TextStyle(
                            color: Color(0xFF1A1A2E),
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                          ),
                          textAlign: TextAlign.center,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  );
                }).toList(),
              );
            },
          ),
        ),
      ],
    );
  }

  // EXPLORE TAB
  Widget _buildExploreTab() {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Explore',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w800,
                color: Color(0xFF1A1A2E),
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              decoration: InputDecoration(
                hintText: 'Search mantras, videos, books...',
                hintStyle: const TextStyle(color: AppTheme.lightText),
                prefixIcon: const Icon(Icons.search, color: Color(0xFFD4724D)),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(
                    color: Color(0xFFD4724D),
                    width: 1.5,
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(
                    color: const Color(0xFFD4724D).withValues(alpha: 0.3),
                    width: 1,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            _buildExploreCategory(
              '🎵 Audio',
              'Mantras & devotional songs',
              const Color(0xFFE8D4C0),
              '/search_audio',
            ),
            const SizedBox(height: 12),
            _buildExploreCategory(
              '🎬 Videos',
              'Spiritual teachings & stories',
              const Color(0xFFFFE5CC),
              '/search_videos',
            ),
            const SizedBox(height: 12),
            _buildExploreCategory(
              '📚 Books',
              'Sacred texts & literature',
              const Color(0xFFE8F4F8),
              '/search_books',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildExploreCategory(
      String title, String desc, Color color, String route) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, route),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: const Color(0xFFD4724D).withValues(alpha: 0.15),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFD4724D).withValues(alpha: 0.05),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF1A1A2E),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  desc,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: Color(0xFF5A5A5A),
                  ),
                ),
              ],
            ),
            const Icon(Icons.arrow_forward_ios,
                size: 16, color: Color(0xFFD4724D)),
          ],
        ),
      ),
    );
  }

  // PROFILE TAB
  Widget _buildProfileTab() {
    return Container(
      color: const Color(0xFFFFF8F0), // Soft cream background
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const SizedBox(height: 20),

              // PROFILE HEADER CARD
              Container(
                padding: const EdgeInsets.all(24),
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
                  children: [
                    // Avatar
                    Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: const LinearGradient(
                          colors: [
                            Color(0xFFD4724D),
                            Color(0xFFFF9369),
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color:
                                const Color(0xFFD4724D).withValues(alpha: 0.3),
                            blurRadius: 12,
                          ),
                        ],
                      ),
                      child: const Center(
                        child: Text(
                          '👤',
                          style: TextStyle(fontSize: 50),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // User Name
                    const Text(
                      'Spiritual Seeker',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF1A1A2E),
                      ),
                    ),
                    const SizedBox(height: 4),

                    // Email
                    const Text(
                      'user@spiritualinsights.com',
                      style: TextStyle(
                        fontSize: 13,
                        color: Color(0xFF5A5A5A),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Stats Row
                    Row(
                      children: [
                        Expanded(
                          child: _buildStatCard('📿 JAP Streak', '7 days'),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _buildStatCard('⭐ Level', 'Advanced'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 28),

              // STATS SECTION
              const Text(
                'Your Progress',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF1A1A2E),
                ),
              ),
              const SizedBox(height: 14),

              // Progress Cards
              _buildProgressCard(
                title: 'Total JAP Count',
                value: '2,456',
                icon: '📿',
                color: const Color(0xFFD4724D),
              ),
              const SizedBox(height: 12),
              _buildProgressCard(
                title: 'Meditation Hours',
                value: '48.5',
                icon: '🧘',
                color: const Color(0xFF7DD3C0),
              ),
              const SizedBox(height: 12),
              _buildProgressCard(
                title: 'Videos Watched',
                value: '34',
                icon: '📹',
                color: const Color(0xFFFFA500),
              ),

              const SizedBox(height: 28),

              // MANAGE PROFILE SECTION
              const Text(
                'Account Settings',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF1A1A2E),
                ),
              ),
              const SizedBox(height: 14),

              // Menu Items
              _buildMenuItemCard(
                icon: Icons.edit_rounded,
                title: 'Edit Profile',
                subtitle: 'Update your name and preferences',
                onTap: () {
                  Navigator.pushNamed(context, '/edit_profile');
                },
              ),
              const SizedBox(height: 10),
              _buildMenuItemCard(
                icon: Icons.notifications_rounded,
                title: 'Notification Settings',
                subtitle: 'Manage reminders and alerts',
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('🔔 Notification Settings'),
                      backgroundColor: Color(0xFFD4724D),
                    ),
                  );
                },
              ),
              const SizedBox(height: 10),
              _buildMenuItemCard(
                icon: Icons.language_rounded,
                title: 'Language',
                subtitle: 'English • हिन्दी • मराठी',
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('🌍 Language Settings'),
                      backgroundColor: Color(0xFF7DD3C0),
                    ),
                  );
                },
              ),
              const SizedBox(height: 10),
              _buildMenuItemCard(
                icon: Icons.help_rounded,
                title: 'Help & Support',
                subtitle: 'FAQs and contact support',
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('💬 Help & Support'),
                      backgroundColor: Color(0xFFFFA500),
                    ),
                  );
                },
              ),

              const SizedBox(height: 28),

              // LOGOUT BUTTON
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.logout_rounded),
                  label: const Text('Logout'),
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: const Text('Logout?'),
                        content: const Text(
                          'Are you sure you want to logout? Your JAP progress will be saved.',
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text('Cancel'),
                          ),
                          TextButton(
                            onPressed: () async {
                              Navigator.pop(context);
                              await ref
                                  .read(authStateProvider.notifier)
                                  .signOut();
                              if (context.mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('👋 Logged out successfully'),
                                    backgroundColor: Color(0xFF1ABC9C),
                                  ),
                                );
                                Navigator.of(context).pushNamedAndRemoveUntil(
                                  AppRoutes.signIn,
                                  (route) => false,
                                );
                              }
                            },
                            child: const Text(
                              'Logout',
                              style: TextStyle(color: Colors.red),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1ABC9C),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Version Info
              const Text(
                'v1.0.0 • Spiritual Insights',
                style: TextStyle(
                  fontSize: 11,
                  color: Color(0xFF5A5A5A),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatCard(String label, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 14),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF8F0),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: const Color(0xFFD4724D).withValues(alpha: 0.15),
          width: 1,
        ),
      ),
      child: Column(
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              color: Color(0xFF5A5A5A),
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: Color(0xFFD4724D),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProgressCard({
    required String title,
    required String value,
    required String icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            color.withValues(alpha: 0.08),
            color.withValues(alpha: 0.04),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: color.withValues(alpha: 0.15),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Text(
                icon,
                style: const TextStyle(fontSize: 28),
              ),
              const SizedBox(width: 14),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF5A5A5A),
                    ),
                  ),
                  const SizedBox(height: 2),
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
            ],
          ),
          Icon(
            Icons.trending_up_rounded,
            color: color.withValues(alpha: 0.5),
            size: 24,
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItemCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: const Color(0xFFD4724D).withValues(alpha: 0.1),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF000000).withValues(alpha: 0.04),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    const Color(0xFFD4724D).withValues(alpha: 0.1),
                    const Color(0xFFFF9369).withValues(alpha: 0.08),
                  ],
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                icon,
                color: const Color(0xFFD4724D),
                size: 22,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF1A1A2E),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFF5A5A5A),
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.arrow_forward_ios_rounded,
              size: 14,
              color: Color(0xFFD4724D),
            ),
          ],
        ),
      ),
    );
  }

  // BOTTOM NAVIGATION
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
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF000000).withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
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
              Icons.explore_rounded,
              color: _selectedIndex == 1
                  ? const Color(0xFFD4724D)
                  : const Color(0xFF9A9A9A),
            ),
            label: 'Explore',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.person_rounded,
              color: _selectedIndex == 2
                  ? const Color(0xFFD4724D)
                  : const Color(0xFF9A9A9A),
            ),
            label: 'Profile',
          ),
        ],
        selectedItemColor: const Color(0xFFD4724D),
        unselectedItemColor: const Color(0xFF9A9A9A),
        selectedLabelStyle:
            const TextStyle(fontWeight: FontWeight.w600, fontSize: 12),
        unselectedLabelStyle:
            const TextStyle(fontWeight: FontWeight.w400, fontSize: 12),
      ),
    );
  }

  // Show NOTIFICATIONS PANEL
  void _showNotificationsPanel() {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Notifications & Reminders',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 16),
            _buildNotificationItem('🔔 JAP Reminder', 'Set daily at 6:00 AM',
                Icons.check_circle, true),
            _buildNotificationItem('📅 Festival Alert', 'Holi - March 25',
                Icons.notifications_active, false),
            _buildNotificationItem('✨ New Content', 'Yoga tutorial uploaded',
                Icons.notifications_active, true),
          ],
        ),
      ),
    );
  }

  Widget _buildNotificationItem(
      String title, String subtitle, IconData icon, bool isEnabled) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF8F0),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: const Color(0xFFD4724D).withValues(alpha: 0.1),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title,
                  style: const TextStyle(
                      fontWeight: FontWeight.w600, fontSize: 13)),
              Text(subtitle,
                  style:
                      const TextStyle(fontSize: 11, color: Color(0xFF5A5A5A))),
            ],
          ),
          Switch(
            value: isEnabled,
            onChanged: (value) {},
            activeColor: const Color(0xFFD4724D),
          ),
        ],
      ),
    );
  }
}
