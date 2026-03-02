import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/mala_session.dart';
import 'package:spiritual_insights/config/app_config.dart';

/// Repository for Mala Sessions (bead counter)
class MalaSessionRepository {
  final FirebaseFirestore _firestore;

  MalaSessionRepository(this._firestore);

  /// Get or create today's mala session
  Future<MalaSession> getTodaySession(String userId) async {
    try {
      final today = DateTime.now();
      final dateStr =
          '${today.year}-${today.month.toString().padLeft(2, '0')}-${today.day.toString().padLeft(2, '0')}';

      final docRef = _firestore
          .collection(AppConfig.malaSessionsCollection)
          .doc('${userId}_$dateStr}');

      final doc = await docRef.get();

      if (doc.exists) {
        return MalaSession.fromFirestore(doc);
      } else {
        // Create new session
        final newSession = MalaSession(
          userId: userId,
          dailyCount: 0,
          totalCount: 0,
          date: dateStr,
          lastUpdated: DateTime.now(),
        );
        await docRef.set(newSession.toFirestore());
        return newSession;
      }
    } catch (e) {
      rethrow;
    }
  }

  /// Increment daily count
  Future<void> incrementDailyCount(String userId, int currentTotal) async {
    try {
      final today = DateTime.now();
      final dateStr =
          '${today.year}-${today.month.toString().padLeft(2, '0')}-${today.day.toString().padLeft(2, '0')}';

      final docRef = _firestore
          .collection(AppConfig.malaSessionsCollection)
          .doc('${userId}_$dateStr}');

      await docRef.update({
        'dailyCount': FieldValue.increment(1),
        'totalCount': currentTotal + 1,
        'lastUpdated': Timestamp.now(),
      });
    } catch (e) {
      rethrow;
    }
  }

  /// Reset daily count
  Future<void> resetDailyCount(String userId) async {
    try {
      final today = DateTime.now();
      final dateStr =
          '${today.year}-${today.month.toString().padLeft(2, '0')}-${today.day.toString().padLeft(2, '0')}';

      final docRef = _firestore
          .collection(AppConfig.malaSessionsCollection)
          .doc('${userId}_$dateStr}');

      await docRef.update({'dailyCount': 0, 'lastUpdated': Timestamp.now()});
    } catch (e) {
      rethrow;
    }
  }

  /// Get session history
  Future<List<MalaSession>> getSessionHistory(String userId, int days) async {
    try {
      final now = DateTime.now();
      final startDate = now.subtract(Duration(days: days));

      final snapshot = await _firestore
          .collection(AppConfig.malaSessionsCollection)
          .where('userId', isEqualTo: userId)
          .where('date', isGreaterThanOrEqualTo: _dateToString(startDate))
          .orderBy('date', descending: true)
          .get();

      return snapshot.docs
          .map((doc) => MalaSession.fromFirestore(doc))
          .toList();
    } catch (e) {
      rethrow;
    }
  }

  String _dateToString(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }
}
