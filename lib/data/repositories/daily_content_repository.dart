import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/daily_content.dart';
import 'package:spiritual_insights/config/app_config.dart';

/// Repository for Daily Content (quotes, mantras)
class DailyContentRepository {
  final FirebaseFirestore _firestore;

  DailyContentRepository(this._firestore);

  /// Get today's daily content
  Future<DailyContent?> getTodayContent(String language) async {
    try {
      final today = DateTime.now();
      final dateStr =
          '${today.year}-${today.month.toString().padLeft(2, '0')}-${today.day.toString().padLeft(2, '0')}';

      final doc = await _firestore
          .collection(AppConfig.dailyContentCollection)
          .doc(dateStr)
          .get();

      if (doc.exists) {
        return DailyContent.fromFirestore(doc);
      }
      return null;
    } catch (e) {
      rethrow;
    }
  }

  /// Get daily content for specific date
  Future<DailyContent?> getContentByDate(String date) async {
    try {
      final doc = await _firestore
          .collection(AppConfig.dailyContentCollection)
          .doc(date)
          .get();

      if (doc.exists) {
        return DailyContent.fromFirestore(doc);
      }
      return null;
    } catch (e) {
      rethrow;
    }
  }

  /// Stream daily content
  Stream<DailyContent?> streamTodayContent(String language) {
    final today = DateTime.now();
    final dateStr =
        '${today.year}-${today.month.toString().padLeft(2, '0')}-${today.day.toString().padLeft(2, '0')}';

    return _firestore
        .collection(AppConfig.dailyContentCollection)
        .doc(dateStr)
        .snapshots()
        .map((doc) {
          if (doc.exists) {
            return DailyContent.fromFirestore(doc);
          }
          return null;
        });
  }
}
