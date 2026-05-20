import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/scene.dart';
import '../services/progress_service.dart';
import '../services/audio_service.dart';
import '../utils/constants.dart';
import '../widgets/sentence_card.dart';
import 'study_screen.dart';

class SceneDetailScreen extends StatelessWidget {
  final Scene scene;

  const SceneDetailScreen({super.key, required this.scene});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('${AppStrings.sceneOf}${scene.displayNumber}幕'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          _buildSceneHeader(),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.only(top: 8, bottom: 24),
              itemCount: scene.sentences.length,
              itemBuilder: (context, index) {
                final sentence = scene.sentences[index];
                return Consumer<ProgressService>(
                  builder: (context, service, _) {
                    return FutureBuilder<bool>(
                      future: service.loadProgress().then((p) =>
                          p.isSentenceCompleted(scene.id, sentence.sentenceNumber)),
                      builder: (context, snapshot) {
                        final isCompleted = snapshot.data ?? false;
                        return GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => MultiProvider(
                                  providers: [
                                    Provider.value(value: sentence),
                                    Provider.value(value: scene),
                                    ChangeNotifierProvider.value(
                                      value: context.read<ProgressService>(),
                                    ),
                                    Provider.value(
                                      value: context.read<AudioService>(),
                                    ),
                                  ],
                                  child: StudyScreen(
                                    scene: scene,
                                    initialIndex: index,
                                  ),
                                ),
                              ),
                            );
                          },
                          child: SentenceCard(
                            sentence: sentence,
                            index: index,
                            isCompleted: isCompleted,
                            onPlayOriginal: () {
                              context.read<AudioService>().playOriginal(
                                    scene.id,
                                    sentence.sentenceNumber,
                                  );
                            },
                          ),
                        );
                      },
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSceneHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      color: AppColors.primary.withValues(alpha: 0.05),
      child: Text(
        scene.title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: AppColors.primary,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}
