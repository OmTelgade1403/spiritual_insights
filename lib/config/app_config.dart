/// Application configuration constants
class AppConfig {
  const AppConfig._();

  /// App name
  static const String appName = 'Spiritual Insights';

  /// App version
  static const String appVersion = '1.0.0';

  /// Supported languages
  static const List<String> supportedLanguages = ['en', 'hi', 'mr'];

  /// Default language
  static const String defaultLanguage = 'en';

  /// Jap Mala default bead count
  static const int defaultBeadCount = 108;

  /// Age groups for content targeting
  static const List<String> ageGroups = [
    'kids',
    'youth',
    'adults',
    'elders',
  ];

  /// Firebase collections
  static const String usersCollection = 'users';
  static const String dailyContentCollection = 'daily_content';
  static const String malaSessionsCollection = 'mala_sessions';
  static const String kidsContentCollection = 'kids_content';
  static const String audioContentCollection = 'audio_content';
  static const String videoContentCollection = 'video_content';
  static const String pdfContentCollection = 'pdf_content';
}
