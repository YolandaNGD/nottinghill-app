import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/scene.dart';

class SceneRepository {
  List<Scene>? _scenes;

  Future<List<Scene>> loadScenes() async {
    if (_scenes != null) return _scenes!;
    final jsonStr = await rootBundle.loadString('assets/data/scenes.json');
    final data = jsonDecode(jsonStr) as Map<String, dynamic>;
    _scenes = (data['scenes'] as List)
        .map((s) => Scene.fromJson(s as Map<String, dynamic>))
        .toList()
      ..sort((a, b) => a.displayNumber.compareTo(b.displayNumber));
    return _scenes!;
  }

  Future<Scene?> getScene(String id) async {
    final scenes = await loadScenes();
    try {
      return scenes.firstWhere((s) => s.id == id);
    } catch (_) {
      return null;
    }
  }

  int get cachedCount => _scenes?.length ?? 0;
}
