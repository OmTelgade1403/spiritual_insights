import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/audio_handler.dart';
import '../models/audio_track.dart';

final audioHandlerProvider = Provider<SpiritualAudioHandler>((ref) {
  throw UnimplementedError('Initialize this in main.dart');
});

final currentTrackProvider = StateProvider<AudioTrack?>((ref) => null);
final isPlayingProvider = StateProvider<bool>((ref) => false);

class AudioController extends StateNotifier<AsyncValue<void>> {
  final SpiritualAudioHandler _audioHandler;
  final Ref _ref;

  AudioController(this._audioHandler, this._ref)
      : super(const AsyncValue.data(null)) {
    _init();
  }

  void _init() {
    _audioHandler.playbackState.listen((state) {
      _ref.read(isPlayingProvider.notifier).state = state.playing;
    });
  }

  Future<void> playTrack(AudioTrack track) async {
    _ref.read(currentTrackProvider.notifier).state = track;
    await _audioHandler.loadPlaylist([track]);
    await _audioHandler.play();
  }

  Future<void> pause() async {
    await _audioHandler.pause();
  }

  Future<void> resume() async {
    await _audioHandler.play();
  }

  Future<void> seek(Duration position) async {
    await _audioHandler.seek(position);
  }
}

final audioControllerProvider =
    StateNotifierProvider<AudioController, AsyncValue<void>>((ref) {
  return AudioController(ref.read(audioHandlerProvider), ref);
});
