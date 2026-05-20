import 'sentence.dart';

class Scene {
  final String id;
  final String title;
  final List<Sentence> sentences;

  Scene({
    required this.id,
    required this.title,
    required this.sentences,
  });

  factory Scene.fromJson(Map<String, dynamic> json) {
    final sentencesList = (json['sentences'] as List<dynamic>?)
            ?.map((s) => Sentence.fromJson(s as Map<String, dynamic>))
            .toList() ??
        [];
    return Scene(
      id: json['id'] as String? ?? '',
      title: json['title'] as String? ?? '',
      sentences: sentencesList,
    );
  }

  int get totalSentences => sentences.length;
  int get displayNumber {
    final match = RegExp(r'\d+').firstMatch(id);
    return match != null ? int.parse(match.group(0)!) : 0;
  }
}
