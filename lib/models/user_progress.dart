import 'dart:convert';

class UserProgress {
  final Map<String, Set<int>> completedSentences;
  final Map<String, int> lastScenePosition;
  int studyStreak;
  DateTime? lastStudyDate;

  UserProgress({
    Map<String, Set<int>>? completedSentences,
    Map<String, int>? lastScenePosition,
    this.studyStreak = 0,
    this.lastStudyDate,
  })  : completedSentences = completedSentences ?? {},
        lastScenePosition = lastScenePosition ?? {};

  bool isSentenceCompleted(String sceneId, int sentenceNum) {
    return completedSentences[sceneId]?.contains(sentenceNum) ?? false;
  }

  void markSentenceCompleted(String sceneId, int sentenceNum) {
    completedSentences.putIfAbsent(sceneId, () => {});
    completedSentences[sceneId]!.add(sentenceNum);
  }

  double getSceneProgress(String sceneId, int totalSentences) {
    final completed = completedSentences[sceneId]?.length ?? 0;
    if (totalSentences == 0) return 0;
    return completed / totalSentences;
  }

  int get totalCompletedSentences {
    return completedSentences.values.fold(0, (sum, set) => sum + set.length);
  }

  Map<String, dynamic> toJson() {
    return {
      'completedSentences': completedSentences.map(
        (k, v) => MapEntry(k, v.toList()),
      ),
      'lastScenePosition': lastScenePosition,
      'studyStreak': studyStreak,
      'lastStudyDate': lastStudyDate?.toIso8601String(),
    };
  }

  factory UserProgress.fromJson(Map<String, dynamic> json) {
    return UserProgress(
      completedSentences: (json['completedSentences'] as Map<String, dynamic>?)
              ?.map((k, v) => MapEntry(k, (v as List).toSet().cast<int>())) ??
          {},
      lastScenePosition:
          (json['lastScenePosition'] as Map<String, dynamic>?)
                  ?.map((k, v) => MapEntry(k, v as int)) ??
              {},
      studyStreak: json['studyStreak'] as int? ?? 0,
      lastStudyDate: json['lastStudyDate'] != null
          ? DateTime.tryParse(json['lastStudyDate'] as String)
          : null,
    );
  }

  String toJsonString() => jsonEncode(toJson());

  factory UserProgress.fromJsonString(String str) {
    return UserProgress.fromJson(jsonDecode(str) as Map<String, dynamic>);
  }
}
