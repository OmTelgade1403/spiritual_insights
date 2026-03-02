import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user_profile.dart';
import 'package:spiritual_insights/config/app_config.dart';

/// Repository for User-related Firestore operations
class UserRepository {
  final FirebaseFirestore _firestore;

  UserRepository(this._firestore);

  /// Get user profile
  Future<UserProfile?> getUserProfile(String userId) async {
    try {
      final doc = await _firestore
          .collection(AppConfig.usersCollection)
          .doc(userId)
          .get();

      if (doc.exists) {
        return UserProfile.fromFirestore(doc);
      }
      return null;
    } catch (e) {
      rethrow;
    }
  }

  /// Create or update user profile
  Future<void> saveUserProfile(UserProfile profile) async {
    try {
      await _firestore
          .collection(AppConfig.usersCollection)
          .doc(profile.userId)
          .set(profile.toFirestore(), SetOptions(merge: true));
    } catch (e) {
      rethrow;
    }
  }

  /// Update user language
  Future<void> updateUserLanguage(String userId, String language) async {
    try {
      await _firestore.collection(AppConfig.usersCollection).doc(userId).update(
        {'language': language},
      );
    } catch (e) {
      rethrow;
    }
  }
}
