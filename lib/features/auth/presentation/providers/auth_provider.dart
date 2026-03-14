import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:spiritual_insights/features/auth/data/models/user_model.dart';

// Firebase instances
final firebaseAuthProvider = Provider((ref) => FirebaseAuth.instance);
final firestoreProvider = Provider((ref) => FirebaseFirestore.instance);

// Current user stream
final currentUserProvider = StreamProvider<User?>((ref) {
  final auth = ref.watch(firebaseAuthProvider);
  return auth.authStateChanges();
});

// User data from Firestore
final userDataProvider = StreamProvider<UserModel?>((ref) {
  final authUser = ref.watch(currentUserProvider).value;

  if (authUser == null) return Stream.value(null);

  final firestore = ref.watch(firestoreProvider);
  return firestore
      .collection('users')
      .doc(authUser.uid)
      .snapshots()
      .map((snap) => snap.exists ? UserModel.fromFirestore(snap) : null);
});

// Auth state notifier
class AuthNotifier extends StateNotifier<AsyncValue<UserModel?>> {
  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;

  AuthNotifier(this._auth, this._firestore)
      : super(const AsyncValue.loading()) {
    _init();
  }

  Future<void> _init() async {
    _auth.authStateChanges().listen((user) async {
      if (user != null) {
        try {
          final doc = await _firestore.collection('users').doc(user.uid).get();
          if (doc.exists) {
            state = AsyncValue.data(UserModel.fromFirestore(doc));
          }
        } catch (e) {
          state = AsyncValue.error(e, StackTrace.current);
        }
      } else {
        state = const AsyncValue.data(null);
      }
    });
  }

  Future<void> signUp({
    required String name,
    required String email,
    required String password,
    required String language,
    required String ageGroup,
  }) async {
    state = const AsyncValue.loading();
    try {
      final userCred = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      final user = UserModel(
        uid: userCred.user!.uid,
        name: name,
        email: email,
        language: language,
        ageGroup: ageGroup,
        createdAt: DateTime.now(),
        isGuest: false,
      );

      await _firestore.collection('users').doc(userCred.user!.uid).set({
        'uid': user.uid,
        'name': user.name,
        'email': user.email,
        'language': user.language,
        'ageGroup': user.ageGroup,
        'createdAt': user.createdAt,
        'isGuest': user.isGuest,
      });

      state = AsyncValue.data(user);
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
      rethrow;
    }
  }

  Future<void> signIn({
    required String email,
    required String password,
  }) async {
    state = const AsyncValue.loading();
    try {
      await _auth.signInWithEmailAndPassword(email: email, password: password);
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
      rethrow;
    }
  }

  Future<void> signInAsGuest() async {
    state = const AsyncValue.loading();
    try {
      await _auth.signInAnonymously();

      final guestUser = UserModel(
        uid: _auth.currentUser!.uid,
        name: 'Guest',
        email: '',
        language: 'en',
        ageGroup: 'kids',
        createdAt: DateTime.now(),
        isGuest: true,
      );

      await _firestore.collection('users').doc(_auth.currentUser!.uid).set({
        'uid': guestUser.uid,
        'name': guestUser.name,
        'email': guestUser.email,
        'language': guestUser.language,
        'ageGroup': guestUser.ageGroup,
        'createdAt': guestUser.createdAt,
        'isGuest': guestUser.isGuest,
      });

      state = AsyncValue.data(guestUser);
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
      rethrow;
    }
  }

  Future<void> updateUserProfile({
    required String bio,
    required String favoriteTopic,
    required bool notificationsEnabled,
  }) async {
    try {
      final uid = _auth.currentUser?.uid;
      if (uid == null) throw Exception('User not authenticated');

      await _firestore.collection('users').doc(uid).update({
        'bio': bio,
        'favoriteTopic': favoriteTopic,
        'notificationsEnabled': notificationsEnabled,
        'profileCompleted': true,
        'updatedAt': DateTime.now(),
      });
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
      rethrow;
    }
  }

  Future<void> signOut() async {
    try {
      await _auth.signOut();
      state = const AsyncValue.data(null);
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
      rethrow;
    }
  }
}

// Auth state provider
final authStateProvider =
    StateNotifierProvider<AuthNotifier, AsyncValue<UserModel?>>((ref) {
  return AuthNotifier(
    ref.watch(firebaseAuthProvider),
    ref.watch(firestoreProvider),
  );
});
