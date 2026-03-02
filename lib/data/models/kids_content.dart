import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';

/// Kids content (stories, audio, videos, PDFs)
class KidsContent extends Equatable {
  final String id;
  final String title;
  final String description;
  final String contentType; // audio, video, pdf, story
  final String category; // god_story, moral_story, etc.
  final String url;
  final String? thumbnailUrl;
  final String language;
  final int ageMin;
  final int ageMax;
  final DateTime createdAt;

  const KidsContent({
    required this.id,
    required this.title,
    required this.description,
    required this.contentType,
    required this.category,
    required this.url,
    this.thumbnailUrl,
    required this.language,
    required this.ageMin,
    required this.ageMax,
    required this.createdAt,
  });

  factory KidsContent.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return KidsContent(
      id: doc.id,
      title: data['title'] ?? '',
      description: data['description'] ?? '',
      contentType: data['contentType'] ?? '',
      category: data['category'] ?? '',
      url: data['url'] ?? '',
      thumbnailUrl: data['thumbnailUrl'],
      language: data['language'] ?? 'en',
      ageMin: data['ageMin'] ?? 3,
      ageMax: data['ageMax'] ?? 12,
      createdAt: (data['createdAt'] as Timestamp).toDate(),
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'title': title,
      'description': description,
      'contentType': contentType,
      'category': category,
      'url': url,
      'thumbnailUrl': thumbnailUrl,
      'language': language,
      'ageMin': ageMin,
      'ageMax': ageMax,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  @override
  List<Object?> get props => [
    id,
    title,
    description,
    contentType,
    category,
    url,
    thumbnailUrl,
    language,
    ageMin,
    ageMax,
    createdAt,
  ];
}
