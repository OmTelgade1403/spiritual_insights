import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:spiritual_insights/data/models/content_category.dart';
import 'package:spiritual_insights/core/providers/firebase_providers.dart';
import 'package:spiritual_insights/services/api_service.dart';

/// Provider for user progress
final userProgressProvider =
    FutureProvider.family<UserProgress, String>((ref, userId) async {
  final firestore = ref.watch(firestoreProvider);

  try {
    final doc = await firestore.collection('user_progress').doc(userId).get();

    if (doc.exists) {
      return UserProgress.fromMap({...doc.data()!, 'userId': userId});
    } else {
      return UserProgress.empty(userId);
    }
  } catch (e) {
    print('Error fetching user progress: $e');
    return UserProgress.empty(userId);
  }
});

/// Provider for updating user progress
final updateUserProgressProvider =
    StateNotifierProvider<UserProgressNotifier, AsyncValue<void>>((ref) {
  final firestore = ref.watch(firestoreProvider);
  return UserProgressNotifier(firestore);
});

class UserProgressNotifier extends StateNotifier<AsyncValue<void>> {
  final FirebaseFirestore _firestore;

  UserProgressNotifier(this._firestore) : super(const AsyncValue.data(null));

  Future<void> incrementJapCount(String userId, String category) async {
    state = const AsyncValue.loading();
    try {
      final docRef = _firestore.collection('user_progress').doc(userId);

      // Get current progress
      final doc = await docRef.get();
      final currentProgress = doc.exists
          ? UserProgress.fromMap({...doc.data()!, 'userId': userId})
          : UserProgress.empty(userId);

      // Calculate new streak
      final lastJapDate = currentProgress.lastJapDate;
      final today = DateTime.now();
      final isToday = lastJapDate.year == today.year &&
          lastJapDate.month == today.month &&
          lastJapDate.day == today.day;

      int newStreak = currentProgress.japStreak;
      if (!isToday) {
        final yesterday = today.subtract(const Duration(days: 1));
        if (lastJapDate.year == yesterday.year &&
            lastJapDate.month == yesterday.month &&
            lastJapDate.day == yesterday.day) {
          newStreak += 1;
        } else {
          newStreak = 1;
        }
      }

      // Update category progress
      final categoryProgress =
          List<CategoryProgress>.from(currentProgress.categoryProgress);
      final existingIndex =
          categoryProgress.indexWhere((cp) => cp.categoryName == category);

      if (existingIndex >= 0) {
        final existing = categoryProgress[existingIndex];
        categoryProgress[existingIndex] = CategoryProgress(
          categoryName: category,
          count: existing.count + 1,
          timeSpent: existing.timeSpent,
        );
      } else {
        categoryProgress.add(CategoryProgress(
          categoryName: category,
          count: 1,
          timeSpent: 0,
        ));
      }

      // Update Firestore
      final todayJap = isToday ? currentProgress.todayJapCount + 1 : 1;

      await docRef.set({
        'userId': userId,
        'totalJapCount': currentProgress.totalJapCount + 1,
        'todayJapCount': todayJap,
        'japStreak': newStreak,
        'meditationHours': currentProgress.meditationHours,
        'videosWatched': currentProgress.videosWatched,
        'lastJapDate': Timestamp.fromDate(today),
        'categoryProgress': categoryProgress.map((cp) => cp.toMap()).toList(),
      }, SetOptions(merge: true));

      state = const AsyncValue.data(null);
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }

  Future<void> incrementVideoWatch(String userId, String category) async {
    state = const AsyncValue.loading();
    try {
      final docRef = _firestore.collection('user_progress').doc(userId);
      final doc = await docRef.get();
      final currentProgress = doc.exists
          ? UserProgress.fromMap({...doc.data()!, 'userId': userId})
          : UserProgress.empty(userId);

      await docRef.set({
        'videosWatched': currentProgress.videosWatched + 1,
      }, SetOptions(merge: true));

      state = const AsyncValue.data(null);
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }

  Future<void> resetDailyJap(String userId) async {
    state = const AsyncValue.loading();
    try {
      await _firestore
          .collection('user_progress')
          .doc(userId)
          .set({'todayJapCount': 0}, SetOptions(merge: true));
      state = const AsyncValue.data(null);
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }
}

/// Provider for filtered content based on category
final filteredAudioProvider =
    FutureProvider.family<List<DevotionalAudio>, String>((ref, category) async {
  final allAudio = await ApiService.fetchDevotionalAudio(query: '');

  if (category == 'All') {
    return allAudio;
  }

  return allAudio
      .where((audio) =>
          (audio.category.toLowerCase().contains(category.toLowerCase())))
      .toList();
});

final filteredVideoProvider =
    FutureProvider.family<List<DevotionalVideo>, String>((ref, category) async {
  final allVideos = await ApiService.fetchDevotionalVideos(query: '');

  if (category == 'All') {
    return allVideos;
  }

  return allVideos
      .where((video) =>
          (video.category.toLowerCase().contains(category.toLowerCase())))
      .toList();
});
