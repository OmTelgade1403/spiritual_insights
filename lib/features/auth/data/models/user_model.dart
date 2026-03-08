import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_model.freezed.dart';

enum AgeGroup { kids, teen, adult, senior }

enum Language { english, hindi, marathi }

@freezed
class UserModel with _$UserModel {
  const factory UserModel({
    required String uid,
    required String name,
    required String email,
    required String language,
    required String ageGroup,
    required DateTime createdAt,
    required bool isGuest,
    String? profileImageUrl,
    String? phoneNumber,
  }) = _UserModel;

  factory UserModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return UserModel(
      uid: doc.id,
      name: data['name'] ?? '',
      email: data['email'] ?? '',
      language: data['language'] ?? 'en',
      ageGroup: data['ageGroup'] ?? 'kids',
      createdAt: (data['createdAt'] as Timestamp).toDate(),
      isGuest: data['isGuest'] ?? false,
      profileImageUrl: data['profileImageUrl'],
      phoneNumber: data['phoneNumber'],
    );
  }
}
