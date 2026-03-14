import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:spiritual_insights/data/repositories/jap_repository.dart';
import 'package:spiritual_insights/models/jap_statistics.dart';
import 'package:spiritual_insights/core/providers/firebase_providers.dart';

final japRepositoryProvider = Provider((ref) {
  return JapRepository();
});

// Today's JAP statistics stream
final todayJapStatsProvider = StreamProvider.family<JapStatistics?, String>(
  (ref, userId) {
    final repository = ref.watch(japRepositoryProvider);
    return repository.todayJapStream(userId);
  },
);

// Week JAP statistics
final weeklyJapStatsProvider =
    FutureProvider.family<List<JapStatistics>, String>(
  (ref, userId) async {
    final repository = ref.watch(japRepositoryProvider);
    return repository.getWeeklyJapStats(userId);
  },
);

// Monthly JAP statistics
final monthlyJapStatsProvider =
    FutureProvider.family<List<JapStatistics>, String>(
  (ref, userId) async {
    final repository = ref.watch(japRepositoryProvider);
    return repository.getMonthlyJapStats(userId);
  },
);

// Overall JAP summary
final japSummaryProvider = FutureProvider.family<JapSummary, String>(
  (ref, userId) async {
    final repository = ref.watch(japRepositoryProvider);
    return repository.getJapSummary(userId);
  },
);

// Increment JAP count
final incrementJapProvider = FutureProvider.family<void, String>(
  (ref, userId) async {
    final repository = ref.watch(japRepositoryProvider);
    await repository.incrementJapCount(userId);

    // Invalidate summary to refresh
    ref.refresh(japSummaryProvider(userId));
    ref.refresh(todayJapStatsProvider(userId));
  },
);

// Reset daily count
final resetJapProvider = FutureProvider.family<void, String>(
  (ref, userId) async {
    final repository = ref.watch(japRepositoryProvider);
    await repository.resetDailyCount(userId);

    // Invalidate summary to refresh
    ref.refresh(japSummaryProvider(userId));
    ref.refresh(todayJapStatsProvider(userId));
  },
);
