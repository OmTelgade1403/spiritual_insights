class DevotionalVideo {
  final String id;
  final String title;
  final String channel;
  final String category;
  final String thumbnailUrl;
  final String videoUrl;
  final Duration duration;
  final int views;
  final int likes;
  final DateTime uploadedDate;
  final String description;

  DevotionalVideo({
    required this.id,
    required this.title,
    required this.channel,
    required this.category,
    required this.thumbnailUrl,
    required this.videoUrl,
    required this.duration,
    required this.views,
    required this.likes,
    required this.uploadedDate,
    required this.description,
  });

  factory DevotionalVideo.fromJson(Map<String, dynamic> json) {
    return DevotionalVideo(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      channel: json['channel'] ?? '',
      category: json['category'] ?? 'Stories',
      thumbnailUrl: json['thumbnailUrl'] ?? '',
      videoUrl: json['videoUrl'] ?? '',
      duration: Duration(seconds: json['duration'] ?? 0),
      views: json['views'] ?? 0,
      likes: json['likes'] ?? 0,
      uploadedDate: DateTime.parse(
          json['uploadedDate'] ?? DateTime.now().toIso8601String()),
      description: json['description'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'channel': channel,
      'category': category,
      'thumbnailUrl': thumbnailUrl,
      'videoUrl': videoUrl,
      'duration': duration.inSeconds,
      'views': views,
      'likes': likes,
      'uploadedDate': uploadedDate.toIso8601String(),
      'description': description,
    };
  }
}
