class DevotionalAudio {
  final String id;
  final String title;
  final String artist;
  final Duration duration;
  final String imageUrl;
  final String audioUrl;
  final String category;
  final String description;

  DevotionalAudio({
    required this.id,
    required this.title,
    required this.artist,
    required this.duration,
    required this.imageUrl,
    required this.audioUrl,
    required this.category,
    required this.description,
  });

  factory DevotionalAudio.fromJson(Map<String, dynamic> json) {
    return DevotionalAudio(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      artist: json['artist'] ?? '',
      duration: Duration(seconds: json['duration'] ?? 0),
      imageUrl: json['imageUrl'] ?? '',
      audioUrl: json['audioUrl'] ?? '',
      category: json['category'] ?? '',
      description: json['description'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'artist': artist,
      'duration': duration.inSeconds,
      'imageUrl': imageUrl,
      'audioUrl': audioUrl,
      'category': category,
      'description': description,
    };
  }
}
