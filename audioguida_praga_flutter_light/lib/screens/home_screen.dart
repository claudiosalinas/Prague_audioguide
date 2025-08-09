import 'package:flutter/material.dart';
import 'detail_screen.dart';

const TRACKS = [
  {
    "file": "25_s.mp3",
    "title": "s"
  },
  {
    "file": "26_.ss.mp3",
    "title": ".ss"
  },
  {
    "file": "27_track_27.mp3",
    "title": "track_27"
  },
  {
    "file": "28_s.mp3",
    "title": "s"
  },
  {
    "file": "29_w.mp3",
    "title": "w"
  },
  {
    "file": "30_.ss.mp3",
    "title": ".ss"
  },
  {
    "file": "31_.s.mp3",
    "title": ".s"
  },
  {
    "file": "32_track_32.mp3",
    "title": "track_32"
  },
  {
    "file": "33_w.mp3",
    "title": "w"
  },
  {
    "file": "34_w.mp3",
    "title": "w"
  },
  {
    "file": "35_ww.mp3",
    "title": "ww"
  },
  {
    "file": "36_s.mp3",
    "title": "s"
  },
  {
    "file": "37_w.mp3",
    "title": "w"
  },
  {
    "file": "38_ss.mp3",
    "title": "ss"
  },
  {
    "file": "39_ss.mp3",
    "title": "ss"
  },
  {
    "file": "40_track_40.mp3",
    "title": "track_40"
  },
  {
    "file": "41_s.mp3",
    "title": "s"
  },
  {
    "file": "42_s.mp3",
    "title": "s"
  },
  {
    "file": "43_track_43.mp3",
    "title": "track_43"
  },
  {
    "file": "44_ss.mp3",
    "title": "ss"
  },
  {
    "file": "45_s.mp3",
    "title": "s"
  },
  {
    "file": "46_track_46.mp3",
    "title": "track_46"
  },
  {
    "file": "47_.s.mp3",
    "title": ".s"
  },
  {
    "file": "48_track_48.mp3",
    "title": "track_48"
  }
];

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Prague Castle Audio Guide')),
      body: ListView.builder(
        itemCount: TRACKS.length,
        itemBuilder: (context, index) {
          final t = TRACKS[index];
          return ListTile(
            leading: const Icon(Icons.audiotrack),
            title: Text(t['title']),
            subtitle: Text(t['file']),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => DetailScreen(track: t)),
              );
            },
          );
        },
      ),
    );
  }
}
