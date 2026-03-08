import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:spiritual_insights/config/app_config.dart';

// ===== Language/Localization Provider =====
final languageProvider = StateProvider<String>((ref) {
  return AppConfig.defaultLanguage;
});

// ===== Age Group Provider =====
final ageGroupProvider = StateProvider<String>((ref) {
  return 'adults';
});

// ===== Jap Mala Bead Count Provider =====
final beadCountProvider = StateProvider<int>((ref) {
  return AppConfig.defaultBeadCount;
});

// ===== UI Theme Provider (Light/Dark) =====
final themeModeProvider = StateProvider<String>((ref) {
  return 'system'; // system, light, dark
});

// ===== Loading State Provider =====
final isLoadingProvider = StateProvider<bool>((ref) {
  return false;
});

// ===== Error Message Provider =====
final errorMessageProvider = StateProvider<String?>((ref) {
  return null;
});
