class DevotionalVideo {
  final String id;
  final String title;
  final String channel;
  final Duration duration;
  final String thumbnailUrl;
  final String videoUrl;
  final String category;
  final String description;
  final int views;
  final int likes;

  DevotionalVideo({
    required this.id,
    required this.title,
    required this.channel,
    required this.duration,
    required this.thumbnailUrl,
    required this.videoUrl,
    required this.category,
    required this.description,
    required this.views,
    this.likes = 0,
  });

  factory DevotionalVideo.fromJson(Map<String, dynamic> json) {
    return DevotionalVideo(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      channel: json['channel'] ?? '',
      duration: Duration(seconds: json['duration'] ?? 0),
      thumbnailUrl: json['thumbnailUrl'] ?? '',
      videoUrl: json['videoUrl'] ?? '',
      category: json['category'] ?? '',
      description: json['description'] ?? '',
      views: json['views'] ?? 0,
      likes: json['likes'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'channel': channel,
      'duration': duration.inSeconds,
      'thumbnailUrl': thumbnailUrl,
      'videoUrl': videoUrl,
      'category': category,
      'description': description,
      'views': views,
      'likes': likes,
    };
  }
}
