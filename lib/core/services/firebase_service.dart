import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseService {
  static final FirebaseAuth _auth = FirebaseAuth.instance;
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Sign Up
  static Future<UserCredential> signUp(String email, String password) async {
    return await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  // Sign In
  static Future<UserCredential> signIn(String email, String password) async {
    return await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  // Sign Out
  static Future<void> signOut() async {
    await _auth.signOut();
  }

  // Get current user
  static User? getCurrentUser() {
    return _auth.currentUser;
  }

  // Save user to Firestore
  static Future<void> saveUser(
    String userId,
    String name,
    String email,
    String language,
    String ageGroup,
  ) async {
    await _firestore.collection('users').doc(userId).set({
      'name': name,
      'email': email,
      'language': language,
      'ageGroup': ageGroup,
      'createdAt': DateTime.now(),
    });
  }

  // Get user from Firestore
  static Future<DocumentSnapshot> getUser(String userId) async {
    return await _firestore.collection('users').doc(userId).get();
  }

  // Get audio tracks
  static Future<QuerySnapshot> getAudioTracks() async {
    return await _firestore.collection('audio_tracks').get();
  }

  // Add to favorites
  static Future<void> addFavorite(String userId, String trackId) async {
    await _firestore
        .collection('users')
        .doc(userId)
        .collection('favorites')
        .doc(trackId)
        .set({'addedAt': DateTime.now()});
  }

  // Save coloring progress
  static Future<void> saveColoringProgress(
    String userId,
    String pageId,
    int completionPercentage,
  ) async {
    await _firestore
        .collection('users')
        .doc(userId)
        .collection('coloring_progress')
        .doc(pageId)
        .set({
      'completionPercentage': completionPercentage,
      'updatedAt': DateTime.now(),
    });
  }
}
