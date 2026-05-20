import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../data/scene_repository.dart';
import '../services/progress_service.dart';
import '../utils/constants.dart';
import '../models/scene.dart';
import '../widgets/progress_bar.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('我的'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Consumer<ProgressService>(
        builder: (context, service, _) {
          return FutureBuilder(
            future: Future.wait([
              service.studyStreak,
              service.totalCompleted,
              service.loadProgress(),
              context.read<SceneRepository>().loadScenes(),
            ]),
            builder: (context, snapshot) {
              if (!snapshot.hasData) {
                return const Center(child: CircularProgressIndicator());
              }
              final data = snapshot.data as List;
              final streak = data[0] as int;
              final completed = data[1] as int;
              final scenes = data[3] as List;

              final totalSentences = scenes.fold<int>(
                  0, (sum, s) => sum + (s as Scene).totalSentences);
              final overallProgress =
                  totalSentences > 0 ? completed / totalSentences : 0.0;

              return SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildHeader(streak, completed),
                    const SizedBox(height: 24),
                    _buildProgressCard(overallProgress, completed, totalSentences),
                    const SizedBox(height: 24),
                    _buildSceneProgressList(scenes, service),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildHeader(int streak, int completed) {
    return Row(
      children: [
        CircleAvatar(
          radius: 36,
          backgroundColor: AppColors.primaryLight,
          child: const Icon(Icons.person, size: 40, color: Colors.white),
        ),
        const SizedBox(width: 16),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '我的学习',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.dark,
              ),
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                const Icon(Icons.local_fire_department,
                    size: 18, color: AppColors.gold),
                const SizedBox(width: 4),
                Text(
                  '连续学习 $streak 天',
                  style: const TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildProgressCard(
      double overallProgress, int completed, int total) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '总进度',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.dark,
              ),
            ),
            const SizedBox(height: 12),
            AppProgressBar(progress: overallProgress, height: 12),
            const SizedBox(height: 8),
            Text(
              '已完成 $completed / $total ${AppStrings.sentences}'
              '（${(overallProgress * 100).toInt()}%）',
              style: const TextStyle(color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSceneProgressList(List scenes, ProgressService service) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          '场景进度',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.dark,
          ),
        ),
        const SizedBox(height: 8),
        ...scenes.map((scene) {
          return FutureBuilder<double>(
            future: service.getSceneProgress(
                (scene as dynamic).id, scene.totalSentences),
            builder: (context, snapshot) {
              final progress = snapshot.data ?? 0.0;
              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  children: [
                    SizedBox(
                      width: 32,
                      child: Text(
                        '${scene.displayNumber}',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: AppColors.primaryLight,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            scene.title,
                            style: const TextStyle(fontSize: 13),
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 4),
                          AppProgressBar(progress: progress, height: 6),
                        ],
                      ),
                    ),
                    SizedBox(
                      width: 40,
                      child: Text(
                        '${(progress * 100).toInt()}%',
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                        textAlign: TextAlign.right,
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        }),
      ],
    );
  }
}
