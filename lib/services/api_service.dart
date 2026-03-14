// import 'package:http/http.dart' as http;
// import 'dart:convert';

class ApiService {
  // static const String _baseUrl = 'https://api.example.com';

  // Fetch devotional audio/songs
  static Future<List<DevotionalAudio>> fetchDevotionalAudio({
    required String query,
    int page = 1,
    int limit = 20,
  }) async {
    try {
      // Using mock data for now - replace with real API
      return _getMockAudioData()
          .where((audio) =>
              audio.title.toLowerCase().contains(query.toLowerCase()))
          .toList();
    } catch (e) {
      throw Exception('Failed to fetch audio: $e');
    }
  }

  // Fetch videos
  static Future<List<DevotionalVideo>> fetchDevotionalVideos({
    required String query,
    int page = 1,
    int limit = 20,
  }) async {
    try {
      return _getMockVideoData()
          .where((video) =>
              video.title.toLowerCase().contains(query.toLowerCase()))
          .toList();
    } catch (e) {
      throw Exception('Failed to fetch videos: $e');
    }
  }

  // Fetch books
  static Future<List<DevotionalBook>> fetchDevotionalBooks({
    required String query,
    int page = 1,
    int limit = 20,
  }) async {
    try {
      return _getMockBookData()
          .where(
              (book) => book.title.toLowerCase().contains(query.toLowerCase()))
          .toList();
    } catch (e) {
      throw Exception('Failed to fetch books: $e');
    }
  }

  // Mock data generators
  static List<DevotionalAudio> _getMockAudioData() {
    return [
      DevotionalAudio(
        id: '1',
        title: 'Hanuman Chalisa',
        artist: 'Kumar Vishwas',
        duration: Duration(minutes: 11),
        imageUrl: 'https://via.placeholder.com/150?text=Hanuman+Chalisa',
        audioUrl: 'https://example.com/audio/hanuman_chalisa.mp3',
        category: 'Mantras',
        description: 'Sacred hymn dedicated to Lord Hanuman',
      ),
      DevotionalAudio(
        id: '2',
        title: 'Gayatri Mantra',
        artist: 'Various',
        duration: Duration(minutes: 5),
        imageUrl: 'https://via.placeholder.com/150?text=Gayatri+Mantra',
        audioUrl: 'https://example.com/audio/gayatri_mantra.mp3',
        category: 'Mantras',
        description: 'Most powerful Vedic mantra',
      ),
      DevotionalAudio(
        id: '3',
        title: 'Bhajans of Mirabai',
        artist: 'Traditional',
        duration: Duration(minutes: 27),
        imageUrl: 'https://via.placeholder.com/150?text=Mirabai+Bhajans',
        audioUrl: 'https://example.com/audio/mirabai_bhajans.mp3',
        category: 'Bhajans',
        description: 'Devotional songs by the saint Mirabai',
      ),
      DevotionalAudio(
        id: '4',
        title: 'OM Meditation',
        artist: 'Meditation Guide',
        duration: Duration(minutes: 20),
        imageUrl: 'https://via.placeholder.com/150?text=OM+Meditation',
        audioUrl: 'https://example.com/audio/om_meditation.mp3',
        category: 'Meditation',
        description: 'Deep meditation with sacred OM chanting',
      ),
      DevotionalAudio(
        id: '5',
        title: 'Shiva Tandava Stotram',
        artist: 'Adi Shankaracharya',
        duration: Duration(minutes: 8),
        imageUrl: 'https://via.placeholder.com/150?text=Shiva+Tandava',
        audioUrl: 'https://example.com/audio/shiva_tandava.mp3',
        category: 'Spiritual',
        description: 'Hymn praising Lord Shiva',
      ),
    ];
  }

  static List<DevotionalVideo> _getMockVideoData() {
    return [
      DevotionalVideo(
        id: '1',
        title: 'Krishna Leela Stories',
        channel: 'Spiritual Channel',
        duration: Duration(minutes: 45),
        thumbnailUrl: 'https://via.placeholder.com/320x180?text=Krishna+Leela',
        videoUrl: 'https://example.com/videos/krishna_leela.mp4',
        category: 'Stories',
        description: 'Stories of Lord Krishna\'s divine play',
        views: 125000,
      ),
      DevotionalVideo(
        id: '2',
        title: 'Yoga for Spiritual Growth',
        channel: 'Yoga Masters',
        duration: Duration(minutes: 30),
        thumbnailUrl: 'https://via.placeholder.com/320x180?text=Yoga+Spiritual',
        videoUrl: 'https://example.com/videos/yoga_spiritual.mp4',
        category: 'Yoga',
        description: 'Ancient yoga practices for spiritual development',
        views: 89000,
      ),
      DevotionalVideo(
        id: '3',
        title: 'Meditation Techniques',
        channel: 'Meditation Experts',
        duration: Duration(minutes: 25),
        thumbnailUrl: 'https://via.placeholder.com/320x180?text=Meditation',
        videoUrl: 'https://example.com/videos/meditation.mp4',
        category: 'Meditation',
        description: 'Guided meditation for inner peace',
        views: 234000,
      ),
      DevotionalVideo(
        id: '4',
        title: 'Ramayan Recitation',
        channel: 'Sacred Texts',
        duration: Duration(minutes: 120),
        thumbnailUrl: 'https://via.placeholder.com/320x180?text=Ramayan',
        videoUrl: 'https://example.com/videos/ramayan.mp4',
        category: 'Text Recitation',
        description: 'Complete Ramayan recitation',
        views: 456000,
      ),
      DevotionalVideo(
        id: '5',
        title: 'Bhagavad Gita Explained',
        channel: 'Gita Teachings',
        duration: Duration(minutes: 95),
        thumbnailUrl: 'https://via.placeholder.com/320x180?text=Bhagavad+Gita',
        videoUrl: 'https://example.com/videos/bhagavad_gita.mp4',
        category: 'Teachings',
        description: 'Deep explanation of Bhagavad Gita verses',
        views: 567000,
      ),
    ];
  }

  static List<DevotionalBook> _getMockBookData() {
    return [
      DevotionalBook(
        id: '1',
        title: 'Bhagavad Gita',
        author: 'Vyasa',
        coverUrl: 'https://via.placeholder.com/150x200?text=Bhagavad+Gita',
        category: 'Sacred Texts',
        description: 'The holy scripture of Hinduism',
        rating: 4.9,
        pages: 700,
      ),
      DevotionalBook(
        id: '2',
        title: 'Hanuman Chalisa',
        author: 'Tulsidas',
        coverUrl: 'https://via.placeholder.com/150x200?text=Hanuman+Chalisa',
        category: 'Devotional Poetry',
        description: '40-verse hymn dedicated to Lord Hanuman',
        rating: 4.8,
        pages: 50,
      ),
      DevotionalBook(
        id: '3',
        title: 'Ramayan',
        author: 'Valmiki',
        coverUrl: 'https://via.placeholder.com/150x200?text=Ramayan',
        category: 'Epic',
        description: 'The great Indian epic about Lord Rama',
        rating: 4.95,
        pages: 1500,
      ),
      DevotionalBook(
        id: '4',
        title: 'Upanishads',
        author: 'Various Rishis',
        coverUrl: 'https://via.placeholder.com/150x200?text=Upanishads',
        category: 'Philosophy',
        description: 'Ancient philosophical texts of Hinduism',
        rating: 4.7,
        pages: 800,
      ),
      DevotionalBook(
        id: '5',
        title: 'Brahman Sutras',
        author: 'Badarayana',
        coverUrl: 'https://via.placeholder.com/150x200?text=Brahman+Sutras',
        category: 'Philosophy',
        description: 'Philosophical aphorisms on ultimate reality',
        rating: 4.6,
        pages: 400,
      ),
    ];
  }
}

// Models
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
}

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
    );
  }
}

class DevotionalBook {
  final String id;
  final String title;
  final String author;
  final String coverUrl;
  final String category;
  final String description;
  final double rating;
  final int pages;

  DevotionalBook({
    required this.id,
    required this.title,
    required this.author,
    required this.coverUrl,
    required this.category,
    required this.description,
    required this.rating,
    required this.pages,
  });

  factory DevotionalBook.fromJson(Map<String, dynamic> json) {
    return DevotionalBook(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      author: json['author'] ?? '',
      coverUrl: json['coverUrl'] ?? '',
      category: json['category'] ?? '',
      description: json['description'] ?? '',
      rating: (json['rating'] ?? 0.0).toDouble(),
      pages: json['pages'] ?? 0,
    );
  }
}
