import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:spiritual_insights/data/models/daily_streak_model.dart';
import 'package:spiritual_insights/features/auth/presentation/providers/auth_provider.dart';

// Daily streak provider
final dailyStreakProvider = StreamProvider.autoDispose<DailyStreak?>((ref) {
  final authUser = ref.watch(currentUserProvider).value;

  if (authUser == null) return Stream.value(null);

  return FirebaseFirestore.instance
      .collection('users')
      .doc(authUser.uid)
      .collection('streaks')
      .doc('daily')
      .snapshots()
      .map((snap) {
    if (snap.exists) {
      return DailyStreak.fromMap(snap.data() ?? {});
    }
    return DailyStreak.initial(authUser.uid);
  });
});

// Daily streak notifier for updating streak
class DailyStreakNotifier extends StateNotifier<AsyncValue<DailyStreak?>> {
  final FirebaseFirestore _firestore;
  final String _userId;

  DailyStreakNotifier(this._firestore, this._userId)
      : super(const AsyncValue.loading()) {
    _init();
  }

  Future<void> _init() async {
    try {
      final doc = await _firestore
          .collection('users')
          .doc(_userId)
          .collection('streaks')
          .doc('daily')
          .get();

      if (doc.exists) {
        state = AsyncValue.data(DailyStreak.fromMap(doc.data() ?? {}));
      } else {
        final streak = DailyStreak.initial(_userId);
        await doc.reference.set(streak.toMap());
        state = AsyncValue.data(streak);
      }
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }

  Future<void> completeDaily({required int pointsEarned}) async {
    try {
      final currentStreak = state.value;
      if (currentStreak == null) return;

      final now = DateTime.now();
      final lastDate = currentStreak.lastCompletedDate;

      // Calculate new streak
      int newStreak = currentStreak.currentStreak;
      if (lastDate.year == now.year &&
          lastDate.month == now.month &&
          lastDate.day == now.day - 1) {
        // Streak continues
        newStreak++;
      } else if (lastDate.year == now.year &&
          lastDate.month == now.month &&
          lastDate.day == now.day) {
        // Already completed today, don't update
        return;
      } else {
        // Streak broken, start new
        newStreak = 1;
      }

      final newLongestStreak = newStreak > currentStreak.longestStreak
          ? newStreak
          : currentStreak.longestStreak;

      final updatedStreak = currentStreak.copyWith(
        currentStreak: newStreak,
        totalDaysCompleted: currentStreak.totalDaysCompleted + 1,
        longestStreak: newLongestStreak,
        totalPoints: currentStreak.totalPoints + pointsEarned,
        lastCompletedDate: now,
      );

      await _firestore
          .collection('users')
          .doc(_userId)
          .collection('streaks')
          .doc('daily')
          .set(updatedStreak.toMap());

      state = AsyncValue.data(updatedStreak);
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
      rethrow;
    }
  }

  Future<void> resetStreak() async {
    try {
      final streak = DailyStreak.initial(_userId);
      await _firestore
          .collection('users')
          .doc(_userId)
          .collection('streaks')
          .doc('daily')
          .set(streak.toMap());

      state = AsyncValue.data(streak);
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
      rethrow;
    }
  }
}

// Daily streak state provider
final dailyStreakStateProvider = StateNotifierProvider.autoDispose<
    DailyStreakNotifier, AsyncValue<DailyStreak?>>((ref) {
  final authUser = ref.watch(currentUserProvider).value;

  if (authUser == null) {
    return DailyStreakNotifier(FirebaseFirestore.instance, '');
  }

  return DailyStreakNotifier(FirebaseFirestore.instance, authUser.uid);
});
