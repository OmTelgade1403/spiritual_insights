class AudioTrack {
  final String id;
  final String title;
  final String artist;
  final String url;
  final String artUri;
  final String category;
  final bool isLocal;

  AudioTrack({
    required this.id,
    required this.title,
    required this.artist,
    required this.url,
    required this.artUri,
    required this.category,
    this.isLocal = false,
  });

  factory AudioTrack.fromJson(Map<String, dynamic> json) {
    return AudioTrack(
      id: json['id'] ?? '',
      title: json['title'] ?? 'Unknown',
      artist: json['artist'] ?? 'Unknown',
      url: json['url'] ?? '',
      artUri: json['artUri'] ?? '',
      category: json['category'] ?? '',
      isLocal: json['isLocal'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'artist': artist,
      'url': url,
      'artUri': artUri,
      'category': category,
      'isLocal': isLocal,
    };
  }
}
