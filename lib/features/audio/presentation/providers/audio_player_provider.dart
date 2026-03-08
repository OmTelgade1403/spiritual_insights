import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:just_audio/just_audio.dart';
import 'package:spiritual_insights/features/audio/data/models/audio_model.dart';

// Audio player instance
final audioPlayerProvider = Provider((ref) => AudioPlayer());

// Firestore reference
final audioFirestoreProvider = Provider((ref) => FirebaseFirestore.instance);

// Get all audio tracks
final audioTracksProvider = FutureProvider<List<AudioTrack>>((ref) async {
  final firestore = ref.watch(audioFirestoreProvider);
  final snapshot = await firestore.collection('audio_tracks').get();
  return snapshot.docs.map((doc) => AudioTrack.fromFirestore(doc)).toList();
});

// Get audio tracks by category
final audioTracksByCategoryProvider =
    FutureProvider.family<List<AudioTrack>, String>((ref, category) async {
  final firestore = ref.watch(audioFirestoreProvider);
  final snapshot = await firestore
      .collection('audio_tracks')
      .where('category', isEqualTo: category)
      .get();
  return snapshot.docs.map((doc) => AudioTrack.fromFirestore(doc)).toList();
});

// Get user audio stats
final userAudioStatsProvider =
    FutureProvider.family<UserAudioStats?, String>((ref, userId) async {
  final firestore = ref.watch(audioFirestoreProvider);
  final snapshot =
      await firestore.collection('user_audio_stats').doc(userId).get();
  if (snapshot.exists) {
    return UserAudioStats.fromFirestore(snapshot);
  }
  return UserAudioStats(userId: userId);
});

// Audio player state notifier
class AudioPlayerNotifier extends StateNotifier<AudioPlayerState> {
  final AudioPlayer _audioPlayer;
  final FirebaseFirestore _firestore;

  AudioPlayerNotifier(this._audioPlayer, this._firestore)
      : super(const AudioPlayerState.initial());

  Future<void> playTrack(AudioTrack track, String? userId) async {
    try {
      state = const AudioPlayerState.loading();
      await _audioPlayer.setUrl(track.audioUrl);
      await _audioPlayer.play();

      state = AudioPlayerState.playing(
        track: track,
        duration: _audioPlayer.duration ?? Duration.zero,
      );

      // Track recent play
      if (userId != null) {
        await _updateRecentlyPlayed(userId, track.trackId);
      }

      // Listen to player progress
      _audioPlayer.positionStream.listen((position) {
        if (state is _Playing) {
          final currentState = state as _Playing;
          state = currentState.copyWith(currentPosition: position);
        }
      });
    } catch (e) {
      state = AudioPlayerState.error(e.toString());
    }
  }

  Future<void> pauseTrack() async {
    try {
      await _audioPlayer.pause();
      if (state is _Playing) {
        final currentState = state as _Playing;
        state = currentState.copyWith(isPlaying: false);
      }
    } catch (e) {
      state = AudioPlayerState.error(e.toString());
    }
  }

  Future<void> resumeTrack() async {
    try {
      await _audioPlayer.play();
      if (state is _Playing) {
        final currentState = state as _Playing;
        state = currentState.copyWith(isPlaying: true);
      }
    } catch (e) {
      state = AudioPlayerState.error(e.toString());
    }
  }

  Future<void> seekToPosition(Duration position) async {
    try {
      await _audioPlayer.seek(position);
    } catch (e) {
      state = AudioPlayerState.error(e.toString());
    }
  }

  Future<void> toggleFavorite(String userId, String trackId) async {
    try {
      final statsRef = _firestore.collection('user_audio_stats').doc(userId);
      await statsRef.update({
        'favorites': FieldValue.arrayUnion([trackId])
      });
    } catch (e) {
      // If document doesn't exist, create it
      await _firestore.collection('user_audio_stats').doc(userId).set({
        'userId': userId,
        'favorites': [trackId],
      });
    }
  }

  Future<void> _updateRecentlyPlayed(String userId, String trackId) async {
    try {
      final statsRef = _firestore.collection('user_audio_stats').doc(userId);
      await statsRef.update({
        'recentPlayed': FieldValue.arrayUnion([trackId])
      }).catchError((_) {
        return statsRef.set({
          'userId': userId,
          'recentPlayed': [trackId],
        });
      });
    } catch (e) {
      // Silently fail for tracking
    }
  }

  void stop() {
    _audioPlayer.stop();
    state = const AudioPlayerState.initial();
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }
}

// Audio player state
sealed class AudioPlayerState {
  const AudioPlayerState();

  const factory AudioPlayerState.initial() = _Initial;
  const factory AudioPlayerState.loading() = _Loading;
  const factory AudioPlayerState.playing({
    required AudioTrack track,
    required Duration duration,
    Duration? currentPosition,
    bool? isPlaying,
  }) = _Playing;
  const factory AudioPlayerState.error(String message) = _Error;
}

class _Initial extends AudioPlayerState {
  const _Initial();
}

class _Loading extends AudioPlayerState {
  const _Loading();
}

class _Playing extends AudioPlayerState {
  final AudioTrack track;
  final Duration duration;
  final Duration currentPosition;
  final bool isPlaying;

  const _Playing({
    required this.track,
    required this.duration,
    this.currentPosition = Duration.zero,
    this.isPlaying = true,
  });

  _Playing copyWith({
    AudioTrack? track,
    Duration? duration,
    Duration? currentPosition,
    bool? isPlaying,
  }) {
    return _Playing(
      track: track ?? this.track,
      duration: duration ?? this.duration,
      currentPosition: currentPosition ?? this.currentPosition,
      isPlaying: isPlaying ?? this.isPlaying,
    );
  }
}

class _Error extends AudioPlayerState {
  final String message;

  const _Error(this.message);
}

// Audio player provider
final audioPlayerStateProvider =
    StateNotifierProvider<AudioPlayerNotifier, AudioPlayerState>((ref) {
  return AudioPlayerNotifier(
    ref.watch(audioPlayerProvider),
    ref.watch(audioFirestoreProvider),
  );
});
