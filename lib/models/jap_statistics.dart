import 'package:cloud_firestore/cloud_firestore.dart';

class JapStatistics {
  final String userId;
  final DateTime date;
  final int japCount;
  final int dailyGoal;
  final List<int> hourlyCounts; // Jap count for each hour (0-23)
  final String notes;
  final DateTime createdAt;
  final DateTime updatedAt;

  JapStatistics({
    required this.userId,
    required this.date,
    required this.japCount,
    required this.dailyGoal,
    required this.hourlyCounts,
    required this.notes,
    required this.createdAt,
    required this.updatedAt,
  });

  factory JapStatistics.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return JapStatistics(
      userId: data['userId'] ?? '',
      date: (data['date'] as Timestamp?)?.toDate() ?? DateTime.now(),
      japCount: data['japCount'] ?? 0,
      dailyGoal: data['dailyGoal'] ?? 108,
      hourlyCounts: List<int>.from(data['hourlyCounts'] ?? []),
      notes: data['notes'] ?? '',
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      updatedAt: (data['updatedAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'userId': userId,
      'date': Timestamp.fromDate(date),
      'japCount': japCount,
      'dailyGoal': dailyGoal,
      'hourlyCounts': hourlyCounts,
      'notes': notes,
      'createdAt': Timestamp.fromDate(createdAt),
      'updatedAt': Timestamp.fromDate(updatedAt),
    };
  }

  double get progressPercentage => (japCount / dailyGoal * 100).clamp(0, 100);
  bool get isDailyGoalMet => japCount >= dailyGoal;
  int get remainingCount => (dailyGoal - japCount).clamp(0, dailyGoal);
}

class JapSummary {
  final int todayCount;
  final int weekCount;
  final int monthCount;
  final int totalCount;
  final List<DailyStats> weeklyStats;
  final double streak;

  JapSummary({
    required this.todayCount,
    required this.weekCount,
    required this.monthCount,
    required this.totalCount,
    required this.weeklyStats,
    required this.streak,
  });
}

class DailyStats {
  final DateTime date;
  final int count;
  final bool goalMet;

  DailyStats({
    required this.date,
    required this.count,
    required this.goalMet,
  });
}
