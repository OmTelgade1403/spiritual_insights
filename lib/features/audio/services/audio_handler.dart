import 'package:just_audio/just_audio.dart';
import 'package:audio_service/audio_service.dart';
import '../models/audio_track.dart';

class SpiritualAudioHandler extends BaseAudioHandler with SeekHandler {
  final _player = AudioPlayer();

  SpiritualAudioHandler() {
    _player.playbackEventStream.map(_transformEvent).pipe(playbackState);
    _player.currentIndexStream.listen((index) {
      if (index != null && queue.value.isNotEmpty) {
        mediaItem.add(queue.value[index]);
      }
    });
  }

  PlaybackState _transformEvent(PlaybackEvent event) {
    return PlaybackState(
      controls: [
        MediaControl.rewind,
        if (_player.playing) MediaControl.pause else MediaControl.play,
        MediaControl.stop,
        MediaControl.fastForward,
      ],
      systemActions: const {
        MediaAction.seek,
        MediaAction.seekForward,
        MediaAction.seekBackward,
      },
      androidCompactActionIndices: const [0, 1, 3],
      processingState: const {
        ProcessingState.idle: AudioProcessingState.idle,
        ProcessingState.loading: AudioProcessingState.loading,
        ProcessingState.buffering: AudioProcessingState.buffering,
        ProcessingState.ready: AudioProcessingState.ready,
        ProcessingState.completed: AudioProcessingState.completed,
      }[_player.processingState]!,
      playing: _player.playing,
      updatePosition: _player.position,
      bufferedPosition: _player.bufferedPosition,
      speed: _player.speed,
      queueIndex: event.currentIndex,
    );
  }

  @override
  Future<void> play() => _player.play();

  @override
  Future<void> pause() => _player.pause();

  @override
  Future<void> seek(Duration position) => _player.seek(position);

  @override
  Future<void> stop() => _player.stop();

  Future<void> loadPlaylist(List<AudioTrack> tracks,
      {int initialIndex = 0}) async {
    final mediaItems = tracks
        .map((t) => MediaItem(
              id: t.id,
              album: t.category,
              title: t.title,
              artist: t.artist,
              artUri: Uri.parse(t.artUri),
              extras: {'url': t.url},
            ))
        .toList();

    queue.add(mediaItems);

    final audioSource = ConcatenatingAudioSource(
      children: tracks
          .map((t) => AudioSource.uri(Uri.parse(t.url), tag: t.id))
          .toList(),
    );

    await _player.setAudioSource(audioSource, initialIndex: initialIndex);
    await play();
  }
}
