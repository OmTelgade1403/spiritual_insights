import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../controllers/audio_controller.dart';
import '../services/download_manager.dart';
import '../widgets/alarm_dialog.dart';

class AudioPlayerScreen extends ConsumerStatefulWidget {
  const AudioPlayerScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<AudioPlayerScreen> createState() => _AudioPlayerScreenState();
}

class _AudioPlayerScreenState extends ConsumerState<AudioPlayerScreen> {
  static const Color creamBg = Color(0xFFFDFBF7);
  static const Color saffronDark = Color(0xFFD35400);
  static const Color saffronLight = Color(0xFFE67E22);

  double _downloadProgress = 0.0;
  bool _isDownloading = false;

  Future<void> _downloadCurrentTrack() async {
    final track = ref.read(currentTrackProvider);
    if (track == null) return;

    setState(() {
      _isDownloading = true;
      _downloadProgress = 0.0;
    });

    final manager = DownloadManager();
    final path = await manager.downloadAudio(
      url: track.url,
      filename: track.title.replaceAll(' ', '_'),
      onProgress: (received, total) {
        if (total != -1) {
          setState(() {
            _downloadProgress = received / total;
          });
        }
      },
    );

    setState(() {
      _isDownloading = false;
    });

    if (path != null && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text('Downloaded successfully for offline playback')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final track = ref.watch(currentTrackProvider);
    final isPlaying = ref.watch(isPlayingProvider);

    if (track == null) {
      return const Scaffold(
        backgroundColor: creamBg,
        body: Center(child: Text('No track selected')),
      );
    }

    return Scaffold(
      backgroundColor: creamBg,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: saffronDark),
        title: const Text('Now Playing', style: TextStyle(color: saffronDark)),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite_border),
            onPressed: () {}, // TODO: Implement favorites locally Hive
          ),
          IconButton(
            icon: const Icon(Icons.alarm_add),
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => AlarmDialog(
                  trackName: track.title,
                  trackUrl: track.url,
                ),
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Artwork
            Container(
              height: 300,
              width: 300,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                      color: saffronDark.withOpacity(0.3),
                      blurRadius: 15,
                      offset: const Offset(0, 8)),
                ],
                image: DecorationImage(
                  image: NetworkImage(track.artUri),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 40),

            // Title & Category
            Text(
              track.title,
              style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              track.category,
              style: const TextStyle(fontSize: 18, color: saffronDark),
            ),
            const SizedBox(height: 40),

            // Controls
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                IconButton(
                  iconSize: 36,
                  icon: const Icon(Icons.skip_previous, color: saffronDark),
                  onPressed: () {},
                ),
                Container(
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: saffronDark,
                  ),
                  child: IconButton(
                    iconSize: 56,
                    icon: Icon(isPlaying ? Icons.pause : Icons.play_arrow,
                        color: Colors.white),
                    onPressed: () {
                      if (isPlaying) {
                        ref.read(audioControllerProvider.notifier).pause();
                      } else {
                        ref.read(audioControllerProvider.notifier).resume();
                      }
                    },
                  ),
                ),
                IconButton(
                  iconSize: 36,
                  icon: const Icon(Icons.skip_next, color: saffronDark),
                  onPressed: () {},
                ),
              ],
            ),
            const SizedBox(height: 40),

            // Download Option
            if (_isDownloading)
              Column(
                children: [
                  LinearProgressIndicator(
                      value: _downloadProgress,
                      color: saffronDark,
                      backgroundColor: saffronLight.withOpacity(0.3)),
                  const SizedBox(height: 8),
                  Text(
                      '${(_downloadProgress * 100).toStringAsFixed(0)}% Downloaded',
                      style: const TextStyle(color: saffronDark)),
                ],
              )
            else
              ElevatedButton.icon(
                onPressed: _downloadCurrentTrack,
                icon: const Icon(Icons.download),
                label: const Text('Download for Offline'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: saffronLight,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30)),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
