import 'package:audioplayers/audioplayers.dart';

class SoundManager {
  static final SoundManager _instance = SoundManager._internal();
  factory SoundManager() => _instance;
  SoundManager._internal();

  final AudioPlayer _player = AudioPlayer();
  bool _isMuted = false;

  bool get isMuted => _isMuted;

  void toggleMute() {
    _isMuted = !_isMuted;
  }

  Future<void> playDiceRoll() async {
    if (_isMuted) return;
    try {
      await _player.play(AssetSource('sounds/dice_roll.mp3'));
    } catch (e) {
      // Sound file not found or error playing - silently fail
      print('Error playing dice roll sound: $e');
    }
  }

  Future<void> playMove() async {
    if (_isMuted) return;
    try {
      await _player.play(AssetSource('sounds/move.mp3'));
    } catch (e) {
      print('Error playing move sound: $e');
    }
  }

  Future<void> playTask() async {
    if (_isMuted) return;
    try {
      await _player.play(AssetSource('sounds/task.mp3'));
    } catch (e) {
      print('Error playing task sound: $e');
    }
  }

  Future<void> playWin() async {
    if (_isMuted) return;
    try {
      await _player.play(AssetSource('sounds/win.mp3'));
    } catch (e) {
      print('Error playing win sound: $e');
    }
  }

  void dispose() {
    _player.dispose();
  }
}
