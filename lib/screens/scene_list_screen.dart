import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../data/scene_repository.dart';
import '../services/progress_service.dart';
import '../utils/constants.dart';
import '../widgets/progress_bar.dart';
import 'scene_detail_screen.dart';

class SceneListScreen extends StatelessWidget {
  const SceneListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('场景列表'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: FutureBuilder(
        future: context.read<SceneRepository>().loadScenes(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('加载失败: ${snapshot.error}'));
          }
          final scenes = snapshot.data!;
          return ListView.builder(
            padding: const EdgeInsets.symmetric(vertical: 8),
            itemCount: scenes.length,
            itemBuilder: (context, index) {
              final scene = scenes[index];
              return _SceneTile(
                scene: scene,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ChangeNotifierProvider.value(
                        value: context.read<ProgressService>(),
                        child: SceneDetailScreen(scene: scene),
                      ),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}

class _SceneTile extends StatelessWidget {
  final dynamic scene;
  final VoidCallback onTap;

  const _SceneTile({required this.scene, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Consumer<ProgressService>(
      builder: (context, service, _) {
        return FutureBuilder<double>(
          future: service.getSceneProgress(scene.id, scene.totalSentences),
          builder: (context, snapshot) {
            final progress = snapshot.data ?? 0.0;
            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              child: ListTile(
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                leading: CircleAvatar(
                  backgroundColor: progress >= 1.0
                      ? AppColors.success
                      : AppColors.primaryLight,
                  child: Text(
                    '${scene.displayNumber}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                title: Text(
                  scene.title,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppProgressBar(progress: progress),
                      const SizedBox(height: 4),
                      Text(
                        '${(progress * 100).toInt()}% · ${scene.totalSentences} ${AppStrings.sentences}',
                        style: const TextStyle(fontSize: 12),
                      ),
                    ],
                  ),
                ),
                trailing: const Icon(Icons.chevron_right),
                onTap: onTap,
              ),
            );
          },
        );
      },
    );
  }
}
