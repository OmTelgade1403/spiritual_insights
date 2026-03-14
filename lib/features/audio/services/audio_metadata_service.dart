import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/audio_track.dart';

class AudioMetadataService {
  Future<List<AudioTrack>> loadTracks() async {
    try {
      final jsonString =
          await rootBundle.loadString('assets/data/audio_data.json');
      final jsonData = json.decode(jsonString);

      final tracksData = jsonData['tracks'] as List;
      return tracksData.map((data) => AudioTrack.fromJson(data)).toList();
    } catch (e) {
      // Log error when logging framework is implemented
      // print('Error loading audio metadata: $e');
      return [];
    }
  }

  Future<List<String>> loadCategories() async {
    try {
      final jsonString =
          await rootBundle.loadString('assets/data/audio_data.json');
      final jsonData = json.decode(jsonString);

      return List<String>.from(jsonData['categories']);
    } catch (e) {
      // Log error when logging framework is implemented
      // print('Error loading categories: $e');
      return [];
    }
  }
}
