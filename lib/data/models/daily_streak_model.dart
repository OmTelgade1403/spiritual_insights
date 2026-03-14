class DailyStreak {
  final String userId;
  final int currentStreak;
  final int totalDaysCompleted;
  final int longestStreak;
  final int totalPoints;
  final DateTime lastCompletedDate;
  final DateTime createdAt;

  DailyStreak({
    required this.userId,
    required this.currentStreak,
    required this.totalDaysCompleted,
    required this.longestStreak,
    required this.totalPoints,
    required this.lastCompletedDate,
    required this.createdAt,
  });

  bool get completedToday {
    final now = DateTime.now();
    return lastCompletedDate.year == now.year &&
        lastCompletedDate.month == now.month &&
        lastCompletedDate.day == now.day;
  }

  bool get canCompleteToday {
    final now = DateTime.now();
    final lastDate = lastCompletedDate;

    // If completed today, cannot complete again
    if (completedToday) {
      return false;
    }

    // If completed yesterday, can complete today
    if (lastDate.year == now.year &&
        lastDate.month == now.month &&
        lastDate.day == now.day - 1) {
      return true;
    }

    // If completed previous days, can complete today
    if (lastDate.isBefore(now)) {
      return true;
    }

    return false;
  }

  DailyStreak copyWith({
    String? userId,
    int? currentStreak,
    int? totalDaysCompleted,
    int? longestStreak,
    int? totalPoints,
    DateTime? lastCompletedDate,
    DateTime? createdAt,
  }) {
    return DailyStreak(
      userId: userId ?? this.userId,
      currentStreak: currentStreak ?? this.currentStreak,
      totalDaysCompleted: totalDaysCompleted ?? this.totalDaysCompleted,
      longestStreak: longestStreak ?? this.longestStreak,
      totalPoints: totalPoints ?? this.totalPoints,
      lastCompletedDate: lastCompletedDate ?? this.lastCompletedDate,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'currentStreak': currentStreak,
      'totalDaysCompleted': totalDaysCompleted,
      'longestStreak': longestStreak,
      'totalPoints': totalPoints,
      'lastCompletedDate': lastCompletedDate.toIso8601String(),
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory DailyStreak.fromMap(Map<String, dynamic> map) {
    return DailyStreak(
      userId: map['userId'] ?? '',
      currentStreak: map['currentStreak'] ?? 0,
      totalDaysCompleted: map['totalDaysCompleted'] ?? 0,
      longestStreak: map['longestStreak'] ?? 0,
      totalPoints: map['totalPoints'] ?? 0,
      lastCompletedDate: DateTime.parse(
          map['lastCompletedDate'] ?? DateTime.now().toIso8601String()),
      createdAt:
          DateTime.parse(map['createdAt'] ?? DateTime.now().toIso8601String()),
    );
  }

  factory DailyStreak.initial(String userId) {
    final now = DateTime.now();
    return DailyStreak(
      userId: userId,
      currentStreak: 0,
      totalDaysCompleted: 0,
      longestStreak: 0,
      totalPoints: 0,
      lastCompletedDate: now.subtract(const Duration(days: 1)),
      createdAt: now,
    );
  }
}
