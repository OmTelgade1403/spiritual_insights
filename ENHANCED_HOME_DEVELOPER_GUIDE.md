# Enhanced Home Screen - Developer Reference & Code Examples

## Table of Contents
1. [Basic Usage](#basic-usage)
2. [Customization Examples](#customization-examples)
3. [Provider Integration](#provider-integration)
4. [Advanced Features](#advanced-features)
5. [Common Scenarios](#common-scenarios)

---

## Basic Usage

### Displaying the Enhanced Home Screen

```dart
// In your main router or navigation
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: EnhancedHomeScreen(),
    );
  }
}
```

### With GoRouter

```dart
final router = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      name: 'home',
      builder: (context, state) => const EnhancedHomeScreen(),
    ),
  ],
);
```

---

## Customization Examples

### 1. Changing the Daily Goal

```dart
// Open enhanced_home_screen.dart and modify _buildTodayJapCard method

// Current implementation:
final goal = stats?.dailyGoal ?? 108;

// To change default goal to 216:
final goal = stats?.dailyGoal ?? 216;

// Or fetch from settings provider:
final goal = ref.watch(userSettingsProvider).japGoal;
```

### 2. Custom Color Theme

```dart
// Create a color provider
final themeColorsProvider = Provider((ref) {
  return {
    'primary': const Color(0xFFD4724D),
    'secondary': const Color(0xFF7DD3C0),
    'accent': const Color(0xFFFFA500),
  };
});

// Use in widget
class EnhancedHomeScreen extends ConsumerStatefulWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = ref.watch(themeColorsProvider);
    
    return Container(
      color: colors['primary'],
      // ... rest of widget
    );
  }
}
```

### 3. Adding New Audio Categories

```dart
// In the state initialization
@override
void initState() {
  super.initState();
  _audioCategories.addAll(['NewCategory1', 'NewCategory2']);
}

// Or define dynamically:
late List<String> _audioCategories;

@override
void initState() {
  super.initState();
  _audioCategories = [
    'All',
    'Mantras',
    'Bhajans',
    'Meditation',
    'Chanting',
    'Teachings',
    'Raag-based',  // New
    'Classical',   // New
  ];
}
```

### 4. Custom Action Buttons

```dart
// Replace or extend _buildQuickActions
Widget _buildQuickActions(String userId) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const Text('Quick Actions'),
      const SizedBox(height: 12),
      Row(
        children: [
          // Existing buttons...
          Expanded(
            child: _buildActionButton(
              icon: Icons.favorite_rounded,
              label: 'Favorites',
              color: Colors.red,
              onTap: () => Navigator.pushNamed(context, '/favorites'),
            ),
          ),
        ],
      ),
    ],
  );
}
```

---

## Provider Integration

### Setting Up JAP Providers

```dart
// In lib/core/providers/jap_providers.dart

// Fetch today's JAP stats
final todayJapStatsProvider =
    FutureProvider.family<JapStats?, String>((ref, userId) async {
  final repository = ref.watch(japRepositoryProvider);
  return repository.getTodayJapStats(userId);
});

// Fetch summary statistics
final japSummaryProvider =
    FutureProvider.family<JapSummary, String>((ref, userId) async {
  final repository = ref.watch(japRepositoryProvider);
  return repository.getJapSummary(userId);
});

// Increment JAP count
final incrementJapProvider =
    FutureProvider.family<void, String>((ref, userId) async {
  final repository = ref.watch(japRepositoryProvider);
  await repository.incrementJapCount(userId);
  // Invalidate to refresh UI
  ref.invalidate(todayJapStatsProvider(userId));
  ref.invalidate(japSummaryProvider(userId));
});
```

### Creating a Custom Provider for Extra Features

```dart
// Add achievements/badges provider
final japAchievementsProvider =
    FutureProvider.family<List<Achievement>, String>((ref, userId) async {
  return await ref
      .watch(firebaseProvider)
      .getUserAchievements(userId);
});

// Use in the widget
ref.watch(japAchievementsProvider(userId)).whenData((achievements) {
  // Display achievements
});
```

---

## Advanced Features

### Implementing Infinite Scroll

```dart
class EnhancedHomeScreen extends ConsumerStatefulWidget {
  @override
  ConsumerState<EnhancedHomeScreen> createState() =>
      _EnhancedHomeScreenState();
}

class _EnhancedHomeScreenState extends ConsumerState<EnhancedHomeScreen> {
  int _audioPage = 1;
  int _videoPage = 1;
  List<DevotionalAudio> _audioList = [];
  List<DevotionalVideo> _videoList = [];
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _loadAudio();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (_scrollController.position.pixels ==
        _scrollController.position.maxScrollExtent) {
      _loadMoreAudio();
    }
  }

  Future<void> _loadAudio() async {
    final data = await ApiService.fetchDevotionalAudio(
      query: '',
      page: 1,
      limit: 20,
    );
    setState(() => _audioList.addAll(data));
  }

  Future<void> _loadMoreAudio() async {
    _audioPage++;
    final data = await ApiService.fetchDevotionalAudio(
      query: '',
      page: _audioPage,
      limit: 20,
    );
    setState(() => _audioList.addAll(data));
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }
}
```

### Adding Search Functionality

```dart
class _EnhancedHomeScreenState extends ConsumerState<EnhancedHomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _selectedIndex == 1
          ? SingleChildScrollView(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: TextField(
                      controller: _searchController,
                      onChanged: (value) => setState(() => _searchQuery = value),
                      decoration: InputDecoration(
                        hintText: 'Search audio...',
                        prefixIcon: const Icon(Icons.search),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                  // Use _searchQuery to filter results
                  FutureBuilder<List<DevotionalAudio>>(
                    future: ApiService.fetchDevotionalAudio(
                      query: _searchQuery,
                    ),
                    builder: (context, snapshot) {
                      // Build search results
                    },
                  ),
                ],
              ),
            )
          : _buildDefaultTab(),
    );
  }
}
```

### Adding Favorites/Bookmarks

```dart
// Add favorites provider
final userFavoritesProvider =
    StateNotifierProvider.family<FavoritesNotifier, Set<String>, String>(
  (ref, userId) => FavoritesNotifier(userId, ref),
);

// Create notifier
class FavoritesNotifier extends StateNotifier<Set<String>> {
  final String userId;
  final Ref ref;

  FavoritesNotifier(this.userId, this.ref) : super({}) {
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    final favorites = await FirebaseFirestore.instance
        .collection('users')
        .doc(userId)
        .collection('favorites')
        .get();
    state = Set.from(favorites.docs.map((doc) => doc.id));
  }

  Future<void> toggleFavorite(String audioId) async {
    if (state.contains(audioId)) {
      state = {...state}..remove(audioId);
    } else {
      state = {...state, audioId};
    }
    // Persist to Firestore
  }
}

// Use in UI
class AudioCardWithFavorite extends ConsumerWidget {
  final DevotionalAudio audio;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favorites = ref.watch(userFavoritesProvider(userId));
    final isFavorite = favorites.contains(audio.id);

    return Stack(
      children: [
        _buildAudioCard(audio),
        Positioned(
          top: 8,
          right: 8,
          child: IconButton(
            icon: Icon(
              isFavorite
                  ? Icons.favorite_rounded
                  : Icons.favorite_border_rounded,
              color: Colors.red,
            ),
            onPressed: () {
              ref
                  .read(userFavoritesProvider(userId).notifier)
                  .toggleFavorite(audio.id);
            },
          ),
        ),
      ],
    );
  }
}
```

---

## Common Scenarios

### Scenario 1: Display User's Name on Home Screen

```dart
Widget _buildHomeTab(String userId) {
  final userProvider =
      FutureProvider.family<User?, String>((ref, id) async {
    return await ref.watch(firebaseProvider).getUser(id);
  });

  return ref.watch(userProvider(userId)).when(
    data: (user) => SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text('Welcome, ${user?.name}! 🙏'),
            // ... rest of content
          ],
        ),
      ),
    ),
    loading: () => const Center(child: CircularProgressIndicator()),
    error: (err, stack) => Center(child: Text('Error: $err')),
  );
}
```

### Scenario 2: Showing Meditation Streak Achievements

```dart
Widget _buildStreakBadge(int streak) {
  late String badge;
  late Color color;

  if (streak >= 365) {
    badge = '🏆 One Year Warrior';
    color = const Color(0xFFFFD700);
  } else if (streak >= 100) {
    badge = '⭐ Century Master';
    color = const Color(0xFF7DD3C0);
  } else if (streak >= 30) {
    badge = '🔥 30-Day Warrior';
    color = const Color(0xFFD4724D);
  } else {
    badge = '🌱 Just Started';
    color = Colors.grey;
  }

  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    decoration: BoxDecoration(
      color: color.withValues(alpha: 0.1),
      border: Border.all(color: color),
      borderRadius: BorderRadius.circular(20),
    ),
    child: Text(badge, style: TextStyle(color: color, fontWeight: FontWeight.w700)),
  );
}
```

### Scenario 3: Filtering by Multiple Criteria

```dart
Future<List<DevotionalAudio>> _filterAudio({
  required String category,
  required String duration, // 'short', 'medium', 'long'
  required String language, // 'en', 'hi', 'mr'
}) async {
  List<DevotionalAudio> audio = await ApiService.fetchDevotionalAudio(query: '');

  return audio
      .where((a) => a.category == category)
      .where((a) {
        if (duration == 'short') return a.duration.inMinutes < 10;
        if (duration == 'medium') return a.duration.inMinutes >= 10 && a.duration.inMinutes < 30;
        if (duration == 'long') return a.duration.inMinutes >= 30;
        return true;
      })
      .where((a) => a.description.contains(language))
      .toList();
}
```

---

## Performance Optimization Tips

### Use const Where Possible

```dart
// Instead of
Widget build(BuildContext context) {
  return Container(
    child: Icon(Icons.play_circle, color: Colors.white),
  );
}

// Use const
const SizedBox _iconSpacer = SizedBox(width: 12);
const IconButton(
  icon: Icon(Icons.play_circle, color: Colors.white),
  onPressed: _playAudio,
)
```

### Implement Efficient Filtering

```dart
// Bad: Creates new list each build
List<DevotionalAudio> filtered(List<DevotionalAudio> items) {
  return items.where((item) =>
    item.category.toLowerCase().contains(query.toLowerCase())
  ).toList();
}

// Good: Use .where() without collecting if not modifying
Iterable<DevotionalAudio> filtered(List<DevotionalAudio> items) {
  return items.where((item) =>
    item.category.toLowerCase().contains(query.toLowerCase())
  );
}
```

---

## Testing Examples

### Widget Test

```dart
testWidgets('Enhanced Home Screen displays JAP progress',
    (WidgetTester tester) async {
  await tester.pumpWidget(
    ProviderContainer(
      overrides: [
        todayJapStatsProvider.overrideWithValue(
          AsyncValue.data(JapStats(jap Count: 50, dailyGoal: 108)),
        ),
      ],
      child: MaterialApp(home: EnhancedHomeScreen()),
    ),
  );

  expect(find.text('50 / 108'), findsOneWidget);
  expect(find.byType(LinearProgressIndicator), findsOneWidget);
});
```

### Provider Test

```dart
test('todayJapStatsProvider returns correct data', async {
  final container = ProviderContainer(
    overrides: [
      // Mock dependencies
    ],
  );

  final stats =
      await container.read(todayJapStatsProvider('user123').future);

  expect(stats.japCount, greaterThanOrEqualTo(0));
  expect(stats.dailyGoal, equals(108));
});
```

---

## FAQ & Troubleshooting

### Q: How do I add real user data instead of mock data?

```dart
//Replace ApiService mock methods with real API calls:
static Future<List<DevotionalAudio>> fetchDevotionalAudio({
  required String query,
  int page = 1,
  int limit = 20,
}) async {
  final response = await http.get(
    Uri.parse('https://your-api.com/audio?q=$query&page=$page&limit=$limit'),
    headers: {
      'Authorization': 'Bearer $token',
    },
  );
  // Parse response and return data
}
```

### Q: How do I persist user selections (favorite category)?

```dart
final selectedAudioCategoryProvider = StateProvider<String>((ref) {
  final preferences = ref.watch(sharedPreferencesProvider);
  return preferences.getString('selectedAudioCategory') ?? 'All';
});
```

---

**Last Updated**: 2024  
**Author**: Spiritual Insights Team  
**Status**: Complete Reference ✅
