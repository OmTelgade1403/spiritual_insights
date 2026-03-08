import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/kids_content.dart';
import '../models/audio_content.dart';
import '../models/video_content.dart';
import '../models/pdf_content.dart';
import 'package:spiritual_insights/config/app_config.dart';

/// Repository for content (kids, audio, video, pdf)
class ContentRepository {
  final FirebaseFirestore _firestore;

  ContentRepository(this._firestore);

  // ===== Kids Content =====
  Future<List<KidsContent>> getKidsContentByCategory(
    String category,
    String language,
  ) async {
    try {
      final snapshot = await _firestore
          .collection(AppConfig.kidsContentCollection)
          .where('category', isEqualTo: category)
          .where('language', isEqualTo: language)
          .get();

      return snapshot.docs
          .map((doc) => KidsContent.fromFirestore(doc))
          .toList();
    } catch (e) {
      rethrow;
    }
  }

  Stream<List<KidsContent>> streamKidsContent(
    String category,
    String language,
  ) {
    return _firestore
        .collection(AppConfig.kidsContentCollection)
        .where('category', isEqualTo: category)
        .where('language', isEqualTo: language)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => KidsContent.fromFirestore(doc))
              .toList(),
        );
  }

  // ===== Audio Content =====
  Future<List<AudioContent>> getAudioByCategory(
    String category,
    String language,
  ) async {
    try {
      final snapshot = await _firestore
          .collection(AppConfig.audioContentCollection)
          .where('category', isEqualTo: category)
          .where('language', isEqualTo: language)
          .get();

      return snapshot.docs
          .map((doc) => AudioContent.fromFirestore(doc))
          .toList();
    } catch (e) {
      rethrow;
    }
  }

  Stream<List<AudioContent>> streamAudioContent(
    String category,
    String language,
  ) {
    return _firestore
        .collection(AppConfig.audioContentCollection)
        .where('category', isEqualTo: category)
        .where('language', isEqualTo: language)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => AudioContent.fromFirestore(doc))
              .toList(),
        );
  }

  // ===== Video Content =====
  Future<List<VideoContent>> getVideosByCategory(
    String category,
    String language,
  ) async {
    try {
      final snapshot = await _firestore
          .collection(AppConfig.videoContentCollection)
          .where('category', isEqualTo: category)
          .where('language', isEqualTo: language)
          .get();

      return snapshot.docs
          .map((doc) => VideoContent.fromFirestore(doc))
          .toList();
    } catch (e) {
      rethrow;
    }
  }

  Stream<List<VideoContent>> streamVideos(String category, String language) {
    return _firestore
        .collection(AppConfig.videoContentCollection)
        .where('category', isEqualTo: category)
        .where('language', isEqualTo: language)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => VideoContent.fromFirestore(doc))
              .toList(),
        );
  }

  // ===== PDF Content =====
  Future<List<PdfContent>> getPdfsByCategory(
    String category,
    String language,
  ) async {
    try {
      final snapshot = await _firestore
          .collection(AppConfig.pdfContentCollection)
          .where('category', isEqualTo: category)
          .where('language', isEqualTo: language)
          .get();

      return snapshot.docs.map((doc) => PdfContent.fromFirestore(doc)).toList();
    } catch (e) {
      rethrow;
    }
  }

  Stream<List<PdfContent>> streamPdfs(String category, String language) {
    return _firestore
        .collection(AppConfig.pdfContentCollection)
        .where('category', isEqualTo: category)
        .where('language', isEqualTo: language)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => PdfContent.fromFirestore(doc))
              .toList(),
        );
  }
}
