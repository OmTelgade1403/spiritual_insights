import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:spiritual_insights/models/jap_statistics.dart';

class JapRepository {
  final _firestore = FirebaseFirestore.instance;

  // Add or update today's JAP count
  Future<void> updateDailyJapCount(
    String userId,
    int count, {
    int dailyGoal = 108,
  }) async {
    try {
      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);
      final hour = now.hour;

      final docRef = _firestore
          .collection('users')
          .doc(userId)
          .collection('jap_statistics')
          .doc(today.toIso8601String().split('T')[0]);

      final doc = await docRef.get();
      List<int> hourlyCounts = List<int>.filled(24, 0);

      if (doc.exists) {
        final data = doc.data() as Map<String, dynamic>;
        hourlyCounts = List<int>.from(data['hourlyCounts'] ?? []);
      }

      hourlyCounts[hour] = count;

      await docRef.set({
        'userId': userId,
        'date': Timestamp.fromDate(today),
        'japCount': hourlyCounts.fold<int>(0, (sum, val) => sum + val),
        'dailyGoal': dailyGoal,
        'hourlyCounts': hourlyCounts,
        'notes': '',
        'createdAt': Timestamp.now(),
        'updatedAt': Timestamp.now(),
      }, SetOptions(merge: true));

      // Update user progress
      await _firestore.collection('users').doc(userId).update({
        'lastJapUpdate': Timestamp.now(),
        'todayJapCount': hourlyCounts.fold<int>(0, (sum, val) => sum + val),
      });
    } catch (e) {
      throw Exception('Failed to update JAP count: $e');
    }
  }

  // Get today's JAP statistics
  Future<JapStatistics?> getTodayJapStats(String userId) async {
    try {
      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);
      final docId = today.toIso8601String().split('T')[0];

      final doc = await _firestore
          .collection('users')
          .doc(userId)
          .collection('jap_statistics')
          .doc(docId)
          .get();

      if (doc.exists) {
        return JapStatistics.fromFirestore(doc);
      }
      return null;
    } catch (e) {
      throw Exception('Failed to get today JAP stats: $e');
    }
  }

  // Get weekly JAP statistics
  Future<List<JapStatistics>> getWeeklyJapStats(String userId) async {
    try {
      final now = DateTime.now();
      final sevenDaysAgo = now.subtract(Duration(days: 7));

      final snapshot = await _firestore
          .collection('users')
          .doc(userId)
          .collection('jap_statistics')
          .where('date',
              isGreaterThanOrEqualTo: Timestamp.fromDate(DateTime(
                  sevenDaysAgo.year, sevenDaysAgo.month, sevenDaysAgo.day)))
          .orderBy('date', descending: true)
          .get();

      return snapshot.docs
          .map((doc) => JapStatistics.fromFirestore(doc))
          .toList();
    } catch (e) {
      throw Exception('Failed to get weekly JAP stats: $e');
    }
  }

  // Get monthly JAP statistics
  Future<List<JapStatistics>> getMonthlyJapStats(String userId) async {
    try {
      final now = DateTime.now();
      final thirtyDaysAgo = now.subtract(Duration(days: 30));

      final snapshot = await _firestore
          .collection('users')
          .doc(userId)
          .collection('jap_statistics')
          .where('date',
              isGreaterThanOrEqualTo: Timestamp.fromDate(DateTime(
                  thirtyDaysAgo.year, thirtyDaysAgo.month, thirtyDaysAgo.day)))
          .orderBy('date', descending: true)
          .get();

      return snapshot.docs
          .map((doc) => JapStatistics.fromFirestore(doc))
          .toList();
    } catch (e) {
      throw Exception('Failed to get monthly JAP stats: $e');
    }
  }

  // Get overall JAP summary
  Future<JapSummary> getJapSummary(String userId) async {
    try {
      final weeklyStats = await getWeeklyJapStats(userId);
      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);

      int todayCount = 0;
      int weekCount = weeklyStats.fold(0, (sum, stat) => sum + stat.japCount);
      int monthCount = 0;
      int totalCount = 0;

      // Get today's count
      final todayStats = weeklyStats.firstWhere(
        (stat) =>
            DateTime(stat.date.year, stat.date.month, stat.date.day) == today,
        orElse: () => JapStatistics(
          userId: userId,
          date: today,
          japCount: 0,
          dailyGoal: 108,
          hourlyCounts: List.filled(24, 0),
          notes: '',
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        ),
      );
      todayCount = todayStats.japCount;

      // Get month count
      final monthlyStats = await getMonthlyJapStats(userId);
      monthCount = monthlyStats.fold(0, (sum, stat) => sum + stat.japCount);

      // Get total count
      final allStats = await _firestore
          .collection('users')
          .doc(userId)
          .collection('jap_statistics')
          .get();
      totalCount = allStats.docs
          .fold(0, (sum, doc) => sum + ((doc['japCount'] as int?) ?? 0));

      // Calculate streak
      int streak = 0;
      final sortedWeekly = weeklyStats
        ..sort((a, b) => b.date.compareTo(a.date));

      for (final stat in sortedWeekly) {
        if (stat.isDailyGoalMet) {
          streak++;
        } else {
          break;
        }
      }

      // Create weekly stats for chart
      List<DailyStats> dailyStatsList = [];
      for (int i = 6; i >= 0; i--) {
        final date = now.subtract(Duration(days: i));
        final dateOnly = DateTime(date.year, date.month, date.day);
        final stat = weeklyStats.firstWhere(
          (s) => DateTime(s.date.year, s.date.month, s.date.day) == dateOnly,
          orElse: () => JapStatistics(
            userId: userId,
            date: dateOnly,
            japCount: 0,
            dailyGoal: 108,
            hourlyCounts: List.filled(24, 0),
            notes: '',
            createdAt: DateTime.now(),
            updatedAt: DateTime.now(),
          ),
        );
        dailyStatsList.add(DailyStats(
          date: dateOnly,
          count: stat.japCount,
          goalMet: stat.isDailyGoalMet,
        ));
      }

      return JapSummary(
        todayCount: todayCount,
        weekCount: weekCount,
        monthCount: monthCount,
        totalCount: totalCount,
        weeklyStats: dailyStatsList,
        streak: streak.toDouble(),
      );
    } catch (e) {
      throw Exception('Failed to get JAP summary: $e');
    }
  }

  // Increment JAP count by 1
  Future<void> incrementJapCount(String userId) async {
    try {
      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);
      final hour = now.hour;
      final docId = today.toIso8601String().split('T')[0];

      final docRef = _firestore
          .collection('users')
          .doc(userId)
          .collection('jap_statistics')
          .doc(docId);

      final doc = await docRef.get();
      List<int> hourlyCounts = List<int>.filled(24, 0);

      if (doc.exists) {
        hourlyCounts = List<int>.from(doc['hourlyCounts'] ?? []);
      }

      hourlyCounts[hour]++;
      final totalCount = hourlyCounts.fold<int>(0, (sum, val) => sum + val);

      await docRef.set({
        'userId': userId,
        'date': Timestamp.fromDate(today),
        'japCount': totalCount,
        'dailyGoal': 108,
        'hourlyCounts': hourlyCounts,
        'notes': '',
        'createdAt': doc.exists ? doc['createdAt'] : Timestamp.now(),
        'updatedAt': Timestamp.now(),
      }, SetOptions(merge: true));

      // Update user progress
      await _firestore.collection('users').doc(userId).update({
        'lastJapUpdate': Timestamp.now(),
        'todayJapCount': totalCount,
      });
    } catch (e) {
      throw Exception('Failed to increment JAP count: $e');
    }
  }

  // Reset daily count
  Future<void> resetDailyCount(String userId) async {
    try {
      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);
      final docId = today.toIso8601String().split('T')[0];

      await _firestore
          .collection('users')
          .doc(userId)
          .collection('jap_statistics')
          .doc(docId)
          .set({
        'userId': userId,
        'date': Timestamp.fromDate(today),
        'japCount': 0,
        'dailyGoal': 108,
        'hourlyCounts': List.filled(24, 0),
        'notes': '',
        'createdAt': Timestamp.now(),
        'updatedAt': Timestamp.now(),
      });

      await _firestore.collection('users').doc(userId).update({
        'todayJapCount': 0,
      });
    } catch (e) {
      throw Exception('Failed to reset daily count: $e');
    }
  }

  // Stream for real-time today's count
  Stream<JapStatistics?> todayJapStream(String userId) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final docId = today.toIso8601String().split('T')[0];

    return _firestore
        .collection('users')
        .doc(userId)
        .collection('jap_statistics')
        .doc(docId)
        .snapshots()
        .map((doc) {
      if (doc.exists) {
        return JapStatistics.fromFirestore(doc);
      }
      return null;
    });
  }
}
