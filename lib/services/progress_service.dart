import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_progress.dart';

class ProgressService extends ChangeNotifier {
  static const _key = 'user_progress';
  UserProgress? _progress;

  Future<UserProgress> loadProgress() async {
    if (_progress != null) return _progress!;
    final prefs = await SharedPreferences.getInstance();
    final jsonStr = prefs.getString(_key);
    if (jsonStr != null) {
      _progress = UserProgress.fromJsonString(jsonStr);
    } else {
      _progress = UserProgress();
    }
    return _progress!;
  }

  Future<void> saveProgress(UserProgress progress) async {
    _progress = progress;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, progress.toJsonString());
    notifyListeners();
  }

  Future<void> markSentenceCompleted(String sceneId, int sentenceNum) async {
    final progress = await loadProgress();
    progress.markSentenceCompleted(sceneId, sentenceNum);

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    if (progress.lastStudyDate == null) {
      progress.studyStreak = 1;
    } else {
      final last = DateTime(
        progress.lastStudyDate!.year,
        progress.lastStudyDate!.month,
        progress.lastStudyDate!.day,
      );
      final diff = today.difference(last).inDays;
      if (diff == 1) {
        progress.studyStreak += 1;
      } else if (diff > 1) {
        progress.studyStreak = 1;
      }
    }
    progress.lastStudyDate = today;

    await saveProgress(progress);
  }

  Future<double> getSceneProgress(String sceneId, int total) async {
    final progress = await loadProgress();
    return progress.getSceneProgress(sceneId, total);
  }

  Future<int> get totalCompleted async {
    final progress = await loadProgress();
    return progress.totalCompletedSentences;
  }

  Future<int> get studyStreak async {
    final progress = await loadProgress();
    return progress.studyStreak;
  }

  Future<String?> get lastSceneId async {
    final progress = await loadProgress();
    if (progress.lastScenePosition.isEmpty) return null;
    final entry = progress.lastScenePosition.entries.last;
    return entry.key;
  }
}
