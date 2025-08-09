import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

class DetailScreen extends StatefulWidget {
  final Map track;
  const DetailScreen({super.key, required this.track});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  final player = AudioPlayer();
  PlayerState _playerState = PlayerState.stopped;
  Duration _duration = Duration.zero;
  Duration _position = Duration.zero;

  @override
  void initState() {
    super.initState();
    player.onPlayerStateChanged.listen((state) {
      setState(() {
        _playerState = state;
      });
    });
    player.onDurationChanged.listen((d) {
      setState(() {
        _duration = d;
      });
    });
    player.onPositionChanged.listen((p) {
      setState(() {
        _position = p;
      });
    });
  }

  @override
  void dispose() {
    player.dispose();
    super.dispose();
  }

  Future<void> _play() async {
    // Play from assets
    await player.play(AssetSource('audio/' + widget.track['file']));
  }

  Future<void> _pause() async {
    await player.pause();
  }

  Future<void> _seek(double seconds) async {
    await player.seek(Duration(seconds: seconds.toInt()));
  }

  @override
  Widget build(BuildContext context) {
    final title = widget.track['title'];
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Icon(Icons.account_balance, size: 120),
            const SizedBox(height: 16),
            Text(title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(widget.track['file']),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  iconSize: 48,
                  icon: Icon(_playerState == PlayerState.playing ? Icons.pause_circle : Icons.play_circle),
                  onPressed: () {
                    if (_playerState == PlayerState.playing) {
                      _pause();
                    } else {
                      _play();
                    }
                  },
                ),
              ],
            ),
            const SizedBox(height: 8),
            if (_duration.inSeconds > 0)
              Slider(
                value: _position.inSeconds.toDouble().clamp(0, _duration.inSeconds.toDouble()),
                min: 0,
                max: _duration.inSeconds.toDouble(),
                onChanged: (v) {
                  _seek(v);
                },
              ),
            const SizedBox(height: 8),
            Text(_formatDuration(_position) + ' / ' + _formatDuration(_duration)),
          ],
        ),
      ),
    );
  }

  String _formatDuration(Duration d) {
    String two(int n) => n.toString().padLeft(2, '0');
    final m = two(d.inMinutes.remainder(60));
    final s = two(d.inSeconds.remainder(60));
    return '$m:$s';
  }
}
