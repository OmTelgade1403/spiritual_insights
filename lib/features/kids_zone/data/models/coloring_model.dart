import 'package:freezed_annotation/freezed_annotation.dart';

part 'coloring_model.freezed.dart';
part 'coloring_model.g.dart';

enum ColoringModule { ganpati, numberBased }

@freezed
class ColoringPage with _$ColoringPage {
  const factory ColoringPage({
    required String pageId,
    required String title,
    required ColoringModule module,
    required String imageUrl, // SVG or PNG outline
    required int pageNumber,
    @Default('') String description,
    @Default({})
    Map<int, String> colorMap, // For number-based: color code -> hex color
  }) = _ColoringPage;

  factory ColoringPage.fromJson(Map<String, dynamic> json) =>
      _$ColoringPageFromJson(json);
}

@freezed
class UserColoringProgress with _$UserColoringProgress {
  const factory UserColoringProgress({
    required String userId,
    required String pageId,
    required double completionPercentage,
    @Default(false) bool isCompleted,
    @Default(0) int stars, // 0-3 stars
    required DateTime lastModified,
    @Default({}) Map<String, String> coloredAreas, // region ID -> hex color
  }) = _UserColoringProgress;

  factory UserColoringProgress.fromJson(Map<String, dynamic> json) =>
      _$UserColoringProgressFromJson(json);
}

// Preloaded Ganpati Coloring Pages
class GanpatiColoringPages {
  static const List<Map<String, String>> pages = [
    {
      'title': 'Ganpati Sitting',
      'description':
          'Lord Ganesh in meditation pose. Color his elephant features and ornaments!',
    },
    {
      'title': 'Dancing Ganpati',
      'description':
          'Cheerful Ganpati in dance pose. Express your creativity with colors!',
    },
    {
      'title': 'Cute Cartoon Ganpati',
      'description':
          'A cute, friendly version of Ganpati. Make it colorful and fun!',
    },
  ];
}

// Number-based coloring guide
class NumberColoringGuide {
  static const Map<int, String> defaultColorMap = {
    1: '#FF0000', // Red
    2: '#FFFF00', // Yellow
    3: '#0000FF', // Blue
    4: '#00AA00', // Green
    5: '#FFA500', // Orange
    6: '#800080', // Purple
  };
}
