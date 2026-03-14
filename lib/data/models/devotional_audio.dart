class DevotionalAudio {
  final String id;
  final String title;
  final String artist;
  final String category;
  final String url;
  final Duration duration;
  final String thumbnailUrl;
  final int plays;
  final DateTime uploadedDate;

  DevotionalAudio({
    required this.id,
    required this.title,
    required this.artist,
    required this.category,
    required this.url,
    required this.duration,
    required this.thumbnailUrl,
    required this.plays,
    required this.uploadedDate,
  });

  factory DevotionalAudio.fromJson(Map<String, dynamic> json) {
    return DevotionalAudio(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      artist: json['artist'] ?? '',
      category: json['category'] ?? 'Mantras',
      url: json['url'] ?? '',
      duration: Duration(seconds: json['duration'] ?? 0),
      thumbnailUrl: json['thumbnailUrl'] ?? '',
      plays: json['plays'] ?? 0,
      uploadedDate: DateTime.parse(
          json['uploadedDate'] ?? DateTime.now().toIso8601String()),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'artist': artist,
      'category': category,
      'url': url,
      'duration': duration.inSeconds,
      'thumbnailUrl': thumbnailUrl,
      'plays': plays,
      'uploadedDate': uploadedDate.toIso8601String(),
    };
  }
}
