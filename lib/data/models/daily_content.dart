import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';

/// Daily spiritual content (quote and mantra)
class DailyContent extends Equatable {
  final String date;
  final String quote;
  final String quoteAuthor;
  final String mantra;
  final String mantraTranslation;
  final String language;

  const DailyContent({
    required this.date,
    required this.quote,
    required this.quoteAuthor,
    required this.mantra,
    required this.mantraTranslation,
    required this.language,
  });

  factory DailyContent.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return DailyContent(
      date: doc.id,
      quote: data['quote'] ?? '',
      quoteAuthor: data['quoteAuthor'] ?? '',
      mantra: data['mantra'] ?? '',
      mantraTranslation: data['mantraTranslation'] ?? '',
      language: data['language'] ?? 'en',
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'quote': quote,
      'quoteAuthor': quoteAuthor,
      'mantra': mantra,
      'mantraTranslation': mantraTranslation,
      'language': language,
    };
  }

  @override
  List<Object?> get props => [
    date,
    quote,
    quoteAuthor,
    mantra,
    mantraTranslation,
    language,
  ];
}
