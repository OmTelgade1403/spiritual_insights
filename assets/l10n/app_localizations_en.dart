// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Spiritual Insights';

  @override
  String get home => 'Home';

  @override
  String get japMala => 'Jap Mala';

  @override
  String get aiGuide => 'AI Guide';

  @override
  String get kidsZone => 'Kids Zone';

  @override
  String get audio => 'Audio';

  @override
  String get videos => 'Videos';

  @override
  String get books => 'Books';

  @override
  String get settings => 'Settings';

  @override
  String get todayQuote => 'Today\'s Quote';

  @override
  String get todayMantra => 'Today\'s Mantra';

  @override
  String dailyCount(int count) {
    return 'Today: $count';
  }

  @override
  String totalCount(int count) {
    return 'Total: $count';
  }

  @override
  String get mantras => 'Mantras';

  @override
  String get bhajans => 'Bhajans';

  @override
  String get aarti => 'Aarti';

  @override
  String get meditation => 'Meditation';

  @override
  String get stories => 'Stories';

  @override
  String get coloring => 'Coloring';

  @override
  String get activities => 'Activities';

  @override
  String get spiritualBooks => 'Spiritual Books';

  @override
  String get kidBooks => 'Kids Books';

  @override
  String get coloringPages => 'Coloring Pages';

  @override
  String get searchBooks => 'Search Books...';

  @override
  String get welcome => 'Welcome';

  @override
  String get exploreFeatures => 'Explore Our Features';

  @override
  String get spiritualGuidance => 'Spiritual Guidance';

  @override
  String get learnStories => 'Learn Stories';

  @override
  String get listenAudio => 'Listen Audio';

  @override
  String get watchVideos => 'Watch Videos';

  @override
  String get readBooks => 'Read Books';

  @override
  String get safe => 'Safe & Age-Appropriate';

  @override
  String get instructions => 'Click beads to count. Double-click to reset.';

  @override
  String get save => 'Save';

  @override
  String get reset => 'Reset';
}
