import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../data/repositories/user_repository.dart';
import '../../data/repositories/daily_content_repository.dart';
import '../../data/repositories/mala_session_repository.dart';
import '../../data/repositories/content_repository.dart';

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
