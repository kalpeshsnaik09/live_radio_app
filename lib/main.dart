import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';

void main() => runApp(const LiveRadioApp());

class LiveRadioApp extends StatelessWidget {
  const LiveRadioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Live Radio',
      theme: ThemeData.dark(),
      home: const RadioHomePage(),
    );
  }
}

class RadioHomePage extends StatefulWidget {
  const RadioHomePage({super.key});

  @override
  State<RadioHomePage> createState() => _RadioHomePageState();
}

class _RadioHomePageState extends State<RadioHomePage> {
  final player = AudioPlayer();
  final streamUrl =
      'https://prclive1.listenon.in/FM91/mp3/128/'; // Radio City 91.1 FM
  bool isPlaying = false;

  @override
  void initState() {
    super.initState();
    player.setUrl(streamUrl);
  }

  void togglePlay() async {
    if (isPlaying) {
      await player.pause();
    } else {
      await player.play();
    }
    setState(() => isPlaying = !isPlaying);
  }

  @override
  void dispose() {
    player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("🎧 Live Radio")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.radio, size: 100),
            const SizedBox(height: 30),
            Text(
              isPlaying
                  ? "Now Playing: Radio City 91.1 FM"
                  : "Press Play to Start",
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 20),
            IconButton(
              iconSize: 80,
              icon: Icon(isPlaying ? Icons.pause_circle : Icons.play_circle),
              onPressed: togglePlay,
            ),
          ],
        ),
      ),
    );
  }
}
