import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../data/repositories/user_repository.dart';
import '../../data/repositories/daily_content_repository.dart';
import '../../data/repositories/mala_session_repository.dart';
import '../../data/repositories/content_repository.dart';
import '../../services/api_service.dart';

// Firestore instance provider
final firestoreProvider = Provider<FirebaseFirestore>((ref) {
  return FirebaseFirestore.instance;
});

// Firebase Auth instance provider
final firebaseAuthProvider = Provider<FirebaseAuth>((ref) {
  return FirebaseAuth.instance;
});

// Repositories
final userRepositoryProvider = Provider<UserRepository>((ref) {
  final firestore = ref.watch(firestoreProvider);
  return UserRepository(firestore);
});

final dailyContentRepositoryProvider = Provider<DailyContentRepository>((ref) {
  final firestore = ref.watch(firestoreProvider);
  return DailyContentRepository(firestore);
});

final malaSessionRepositoryProvider = Provider<MalaSessionRepository>((ref) {
  final firestore = ref.watch(firestoreProvider);
  return MalaSessionRepository(firestore);
});

final contentRepositoryProvider = Provider<ContentRepository>((ref) {
  final firestore = ref.watch(firestoreProvider);
  return ContentRepository(firestore);
});

// Auth state provider
final authStateProvider = StreamProvider<User?>((ref) {
  return ref.watch(firebaseAuthProvider).authStateChanges();
});

// Current user UID provider
final currentUserIdProvider = Provider<String?>((ref) {
  final authState = ref.watch(authStateProvider);
  return authState.whenData((user) => user?.uid).value;
});

// API Service provider
final apiServiceProvider = Provider<ApiService>((ref) {
  return ApiService();
});

// Selected category provider for filtering
final selectedCategoryProvider = StateProvider<String>((ref) => 'All');

// User profile data provider
final userProfileProvider =
    FutureProvider.family<Map<String, dynamic>?, String>((ref, userId) async {
  final firestore = ref.watch(firestoreProvider);
  try {
    final doc = await firestore.collection('users').doc(userId).get();
    return doc.data();
  } catch (e) {
    throw Exception('Failed to load user profile: $e');
  }
});

// Real-time user data stream
final userDataStreamProvider =
    StreamProvider.family<Map<String, dynamic>?, String>((ref, userId) {
  final firestore = ref.watch(firestoreProvider);
  return firestore
      .collection('users')
      .doc(userId)
      .snapshots()
      .map((doc) => doc.data());
});
