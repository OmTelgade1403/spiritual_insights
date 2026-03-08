import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';

/// Jap Mala session tracking
class MalaSession extends Equatable {
  final String userId;
  final int dailyCount;
  final int totalCount;
  final String date;
  final DateTime lastUpdated;

  const MalaSession({
    required this.userId,
    required this.dailyCount,
    required this.totalCount,
    required this.date,
    required this.lastUpdated,
  });

  factory MalaSession.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return MalaSession(
      userId: data['userId'] ?? '',
      dailyCount: data['dailyCount'] ?? 0,
      totalCount: data['totalCount'] ?? 0,
      date: data['date'] ?? '',
      lastUpdated: (data['lastUpdated'] as Timestamp).toDate(),
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'userId': userId,
      'dailyCount': dailyCount,
      'totalCount': totalCount,
      'date': date,
      'lastUpdated': Timestamp.fromDate(lastUpdated),
    };
  }

  MalaSession copyWith({
    String? userId,
    int? dailyCount,
    int? totalCount,
    String? date,
    DateTime? lastUpdated,
  }) {
    return MalaSession(
      userId: userId ?? this.userId,
      dailyCount: dailyCount ?? this.dailyCount,
      totalCount: totalCount ?? this.totalCount,
      date: date ?? this.date,
      lastUpdated: lastUpdated ?? this.lastUpdated,
    );
  }

  @override
  List<Object?> get props => [
    userId,
    dailyCount,
    totalCount,
    date,
    lastUpdated,
  ];
}
