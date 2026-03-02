import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';

/// Video content
class VideoContent extends Equatable {
  final String id;
  final String title;
  final String description;
  final String url;
  final String thumbnailUrl;
  final String category; // short_story, festival, kids_story
  final int durationSeconds;
  final String language;
  final String? ageGroup; // kids, youth, adults
  final DateTime createdAt;

  const VideoContent({
    required this.id,
    required this.title,
    required this.description,
    required this.url,
    required this.thumbnailUrl,
    required this.category,
    required this.durationSeconds,
    required this.language,
    this.ageGroup,
    required this.createdAt,
  });

  factory VideoContent.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return VideoContent(
      id: doc.id,
      title: data['title'] ?? '',
      description: data['description'] ?? '',
      url: data['url'] ?? '',
      thumbnailUrl: data['thumbnailUrl'] ?? '',
      category: data['category'] ?? '',
      durationSeconds: data['durationSeconds'] ?? 0,
      language: data['language'] ?? 'en',
      ageGroup: data['ageGroup'],
      createdAt: (data['createdAt'] as Timestamp).toDate(),
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'title': title,
      'description': description,
      'url': url,
      'thumbnailUrl': thumbnailUrl,
      'category': category,
      'durationSeconds': durationSeconds,
      'language': language,
      'ageGroup': ageGroup,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  @override
  List<Object?> get props => [
    id,
    title,
    description,
    url,
    thumbnailUrl,
    category,
    durationSeconds,
    language,
    ageGroup,
    createdAt,
  ];
}
