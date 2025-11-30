import 'package:audioplayers/audioplayers.dart';

class AudioService {
  static final AudioService _instance = AudioService._internal();
  factory AudioService() => _instance;
  AudioService._internal();

  final AudioPlayer _player = AudioPlayer();

  Future<void> init() async {
    await _player.setReleaseMode(ReleaseMode.loop);
    await _player.setVolume(0.5);
  }

  Future<void> playMusic() async {
    await _player.play(AssetSource('audio/music.mp3'));
  }

  Future<void> stopMusic() async {
    await _player.stop();
  }

  void dispose() {
    _player.dispose();
  }
}
