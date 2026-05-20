import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/services.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:record/record.dart';
import 'package:path_provider/path_provider.dart';

class AudioService {
  final AudioPlayer _player = AudioPlayer();
  final AudioRecorder _recorder = AudioRecorder();
  String? _recordingPath;

  String _audioPath(String sceneId, int sentenceNum) =>
      'assets/audio/${sceneId}_${sentenceNum.toString().padLeft(3, '0')}.m4a';

  Future<void> playOriginal(String sceneId, int sentenceNum) async {
    await _player.stop();
    final path = _audioPath(sceneId, sentenceNum);
    try {
      if (kIsWeb) {
        // On web, use root-relative URL (AssetSource resolves incorrectly
        // when Flutter app runs from a sub-path in dev mode)
        await _player.play(UrlSource('/$path'));
      } else {
        await _player.play(AssetSource(path));
      }
    } catch (_) {
      // Audio file not yet available
    }
  }

  Future<void> playUrl(String url) async {
    await _player.stop();
    await _player.play(UrlSource(url));
  }

  Future<void> startRecording() async {
    final dir = await getTemporaryDirectory();
    _recordingPath =
        '${dir.path}/recording_${DateTime.now().millisecondsSinceEpoch}.m4a';
    await _recorder.start(const RecordConfig(), path: _recordingPath!);
  }

  Future<String?> stopRecording() async {
    await _recorder.stop();
    return _recordingPath;
  }

  Future<void> playRecording(String path) async {
    await _player.stop();
    await _player.play(DeviceFileSource(path));
  }

  Future<void> stopPlayback() async {
    await _player.stop();
  }

  void dispose() {
    _player.dispose();
    _recorder.dispose();
  }
}
