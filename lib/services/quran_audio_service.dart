import 'package:flutter/foundation.dart';
import 'package:just_audio/just_audio.dart';

class QuranAudioService extends ChangeNotifier {
  final AudioPlayer _player = AudioPlayer();

  int? _playingAyah;

  bool isPlayingAyah(int ayahNumber) {
    return _playingAyah == ayahNumber && _player.playing;
  }

  Future<void> play({
    required String url,
    required int ayahNumber,
  }) async {
    // Jika ayat yang sama sedang diputar → pause
    if (_playingAyah == ayahNumber && _player.playing) {
      await _player.pause();
      _playingAyah = null;
      notifyListeners();
      return;
    }

    // Ganti ayat / mulai baru
    _playingAyah = ayahNumber;
    await _player.setUrl(url);
    await _player.play();
    notifyListeners();
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }
}
