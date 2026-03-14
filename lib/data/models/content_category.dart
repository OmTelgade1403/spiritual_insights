/// Content categories for filtering
enum ContentCategory {
  all('All'),
  mantras('Mantras'),
  meditations('Meditations'),
  stories('Stories'),
  yoga('Yoga'),
  teachings('Teachings'),
  bhajans('Bhajans'),
  sutras('Sutras');

  final String displayName;
  const ContentCategory(this.displayName);

  bool matches(String? contentCategory) {
    if (this == ContentCategory.all) return true;
    if (contentCategory == null) return false;
    return contentCategory.toLowerCase().contains(displayName.toLowerCase());
  }
}

/// Enhanced user progress model
class UserProgress {
  final String userId;
  final int totalJapCount;
  final int todayJapCount;
  final int japStreak;
  final int meditationHours;
  final int videosWatched;
  final DateTime lastJapDate;
  final List<CategoryProgress> categoryProgress;

  UserProgress({
    required this.userId,
    required this.totalJapCount,
    required this.todayJapCount,
    required this.japStreak,
    required this.meditationHours,
    required this.videosWatched,
    required this.lastJapDate,
    required this.categoryProgress,
  });

  factory UserProgress.empty(String userId) {
    return UserProgress(
      userId: userId,
      totalJapCount: 0,
      todayJapCount: 0,
      japStreak: 0,
      meditationHours: 0,
      videosWatched: 0,
      lastJapDate: DateTime.now(),
      categoryProgress: [],
    );
  }

  factory UserProgress.fromMap(Map<String, dynamic> map) {
    return UserProgress(
      userId: map['userId'] ?? '',
      totalJapCount: map['totalJapCount'] ?? 0,
      todayJapCount: map['todayJapCount'] ?? 0,
      japStreak: map['japStreak'] ?? 0,
      meditationHours: map['meditationHours'] ?? 0,
      videosWatched: map['videosWatched'] ?? 0,
      lastJapDate: map['lastJapDate'] as DateTime? ?? DateTime.now(),
      categoryProgress: (map['categoryProgress'] as List?)
              ?.map((e) => CategoryProgress.fromMap(e))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'totalJapCount': totalJapCount,
      'todayJapCount': todayJapCount,
      'japStreak': japStreak,
      'meditationHours': meditationHours,
      'videosWatched': videosWatched,
      'lastJapDate': lastJapDate,
      'categoryProgress': categoryProgress.map((e) => e.toMap()).toList(),
    };
  }
}

/// Category-specific progress tracking
class CategoryProgress {
  final String categoryName;
  final int count;
  final int timeSpent; // in minutes

  CategoryProgress({
    required this.categoryName,
    required this.count,
    required this.timeSpent,
  });

  factory CategoryProgress.fromMap(Map<String, dynamic> map) {
    return CategoryProgress(
      categoryName: map['categoryName'] ?? '',
      count: map['count'] ?? 0,
      timeSpent: map['timeSpent'] ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'categoryName': categoryName,
      'count': count,
      'timeSpent': timeSpent,
    };
  }
}
