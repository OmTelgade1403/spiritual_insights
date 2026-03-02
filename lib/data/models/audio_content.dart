import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';

/// Audio content (bhajans, mantras, aarti, meditation)
class AudioContent extends Equatable {
  final String id;
  final String title;
  final String description;
  final String category; // bhajan, mantra, aarti, meditation
  final String url;
  final String? artist;
  final int durationSeconds;
  final String language;
  final String thumbnailUrl;
  final DateTime createdAt;

  const AudioContent({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.url,
    this.artist,
    required this.durationSeconds,
    required this.language,
    required this.thumbnailUrl,
    required this.createdAt,
  });

  factory AudioContent.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return AudioContent(
      id: doc.id,
      title: data['title'] ?? '',
      description: data['description'] ?? '',
      category: data['category'] ?? '',
      url: data['url'] ?? '',
      artist: data['artist'],
      durationSeconds: data['durationSeconds'] ?? 0,
      language: data['language'] ?? 'en',
      thumbnailUrl: data['thumbnailUrl'] ?? '',
      createdAt: (data['createdAt'] as Timestamp).toDate(),
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'title': title,
      'description': description,
      'category': category,
      'url': url,
      'artist': artist,
      'durationSeconds': durationSeconds,
      'language': language,
      'thumbnailUrl': thumbnailUrl,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  @override
  List<Object?> get props => [
    id,
    title,
    description,
    category,
    url,
    artist,
    durationSeconds,
    language,
    thumbnailUrl,
    createdAt,
  ];
}
