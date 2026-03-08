import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';

/// PDF content (books, manuals, coloring pages)
class PdfContent extends Equatable {
  final String id;
  final String title;
  final String description;
  final String url;
  final String category; // book, manuals, coloring, moral_stories
  final String language;
  final int pageCount;
  final String? author;
  final String? thumbnailUrl;
  final DateTime createdAt;

  const PdfContent({
    required this.id,
    required this.title,
    required this.description,
    required this.url,
    required this.category,
    required this.language,
    required this.pageCount,
    this.author,
    this.thumbnailUrl,
    required this.createdAt,
  });

  factory PdfContent.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return PdfContent(
      id: doc.id,
      title: data['title'] ?? '',
      description: data['description'] ?? '',
      url: data['url'] ?? '',
      category: data['category'] ?? '',
      language: data['language'] ?? 'en',
      pageCount: data['pageCount'] ?? 0,
      author: data['author'],
      thumbnailUrl: data['thumbnailUrl'],
      createdAt: (data['createdAt'] as Timestamp).toDate(),
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'title': title,
      'description': description,
      'url': url,
      'category': category,
      'language': language,
      'pageCount': pageCount,
      'author': author,
      'thumbnailUrl': thumbnailUrl,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  @override
  List<Object?> get props => [
    id,
    title,
    description,
    url,
    category,
    language,
    pageCount,
    author,
    thumbnailUrl,
    createdAt,
  ];
}
