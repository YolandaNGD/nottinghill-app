import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/scene.dart';
import '../models/sentence.dart';
import '../services/progress_service.dart';
import '../services/audio_service.dart';
import '../utils/constants.dart';
import '../widgets/teaching_note_widget.dart';

class StudyScreen extends StatefulWidget {
  final Scene scene;
  final int initialIndex;

  const StudyScreen({
    super.key,
    required this.scene,
    required this.initialIndex,
  });

  @override
  State<StudyScreen> createState() => _StudyScreenState();
}

class _StudyScreenState extends State<StudyScreen> {
  late int _currentIndex;
  bool _isRecording = false;
  String? _recordingPath;
  bool _showTranslation = true;
  bool _isCompleted = false;

  Sentence get _sentence => widget.scene.sentences[_currentIndex];

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
    _checkCompleted();
  }

  void _checkCompleted() async {
    final service = context.read<ProgressService>();
    final progress = await service.loadProgress();
    setState(() {
      _isCompleted =
          progress.isSentenceCompleted(widget.scene.id, _sentence.sentenceNumber);
    });
  }

  void _goToSentence(int delta) {
    final newIndex = _currentIndex + delta;
    if (newIndex < 0 || newIndex >= widget.scene.sentences.length) return;
    setState(() {
      _currentIndex = newIndex;
      _recordingPath = null;
      _isRecording = false;
    });
    _checkCompleted();
  }

  @override
  Widget build(BuildContext context) {
    final s = _sentence;
    final total = widget.scene.sentences.length;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          '${widget.scene.title} · ${_currentIndex + 1}/$total',
          style: const TextStyle(fontSize: 15),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          _buildProgressIndicator(total),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSentenceNumber(s),
                  const SizedBox(height: 12),
                  _buildEnglish(s),
                  const SizedBox(height: 8),
                  if (_showTranslation) _buildChinese(s),
                  const SizedBox(height: 4),
                  _buildToggleTranslation(),
                  const SizedBox(height: 16),
                  TeachingNoteWidget(
                    vocab: s.vocab,
                    pron: s.pron,
                    culture: s.culture,
                  ),
                  const SizedBox(height: 24),
                  _buildAudioControls(),
                  if (_isCompleted)
                    const Padding(
                      padding: EdgeInsets.only(top: 16),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.check_circle,
                              color: AppColors.success, size: 20),
                          SizedBox(width: 6),
                          Text(
                            '本句已掌握',
                            style: TextStyle(
                              color: AppColors.success,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ),
          _buildBottomNav(total),
        ],
      ),
    );
  }

  Widget _buildProgressIndicator(int total) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(0),
      child: LinearProgressIndicator(
        value: (_currentIndex + 1) / total,
        backgroundColor: Colors.grey[200],
        valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primaryLight),
        minHeight: 3,
      ),
    );
  }

  Widget _buildSentenceNumber(Sentence s) {
    return Text(
      '#${s.sentenceNumber}',
      style: const TextStyle(
        color: AppColors.primaryLight,
        fontWeight: FontWeight.bold,
        fontSize: 14,
      ),
    );
  }

  Widget _buildEnglish(Sentence s) {
    return Text(
      s.en,
      style: const TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.bold,
        height: 1.4,
        color: AppColors.dark,
      ),
    );
  }

  Widget _buildChinese(Sentence s) {
    return Text(
      s.cn,
      style: TextStyle(
        fontSize: 17,
        color: Colors.grey[600],
        height: 1.5,
      ),
    );
  }

  Widget _buildToggleTranslation() {
    return GestureDetector(
      onTap: () => setState(() => _showTranslation = !_showTranslation),
      child: Row(
        children: [
          Icon(
            _showTranslation ? Icons.visibility : Icons.visibility_off,
            size: 16,
            color: Colors.grey,
          ),
          const SizedBox(width: 4),
          Text(
            _showTranslation ? '隐藏中文' : '显示中文',
            style: const TextStyle(color: Colors.grey, fontSize: 12),
          ),
        ],
      ),
    );
  }

  Widget _buildAudioControls() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _ControlButton(
          icon: Icons.volume_up,
          label: AppStrings.playOriginal,
          onTap: () {
            context
                .read<AudioService>()
                .playOriginal(widget.scene.id, _sentence.sentenceNumber);
          },
        ),
        const SizedBox(width: 16),
        _ControlButton(
          icon: _isRecording ? Icons.stop : Icons.mic,
          label: _isRecording ? '停止录音' : AppStrings.record,
          color: _isRecording ? AppColors.accent : null,
          onTap: () async {
            final audio = context.read<AudioService>();
            if (_isRecording) {
              final path = await audio.stopRecording();
              setState(() {
                _isRecording = false;
                _recordingPath = path;
              });
            } else {
              await audio.startRecording();
              setState(() => _isRecording = true);
            }
          },
        ),
        if (_recordingPath != null) ...[
          const SizedBox(width: 16),
          _ControlButton(
            icon: Icons.play_arrow,
            label: AppStrings.playRecording,
            onTap: () {
              context
                  .read<AudioService>()
                  .playRecording(_recordingPath!);
            },
          ),
        ],
      ],
    );
  }

  Widget _buildBottomNav(int total) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        children: [
          if (_currentIndex > 0)
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () => _goToSentence(-1),
                icon: const Icon(Icons.arrow_back),
                label: const Text('上一句'),
              ),
            ),
          if (_currentIndex > 0 && _currentIndex < total - 1)
            const SizedBox(width: 12),
          Expanded(
            child: ElevatedButton.icon(
              onPressed: () async {
                final service = context.read<ProgressService>();
                await service.markSentenceCompleted(
                    widget.scene.id, _sentence.sentenceNumber);
                setState(() => _isCompleted = true);
                if (_currentIndex < total - 1) {
                  _goToSentence(1);
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('恭喜完成本场景所有句子！')),
                  );
                }
              },
              icon: Icon(_isCompleted ? Icons.check : Icons.check_circle_outline),
              label: Text(_currentIndex < total - 1 ? '下一句' : '完成'),
            ),
          ),
          if (_currentIndex < total - 1) ...[
            const SizedBox(width: 12),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () => _goToSentence(1),
                icon: const Icon(Icons.arrow_forward),
                label: const Text('下一句'),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _ControlButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color? color;
  final VoidCallback? onTap;

  const _ControlButton({
    required this.icon,
    required this.label,
    this.color,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final c = color ?? AppColors.primaryLight;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          border: Border.all(color: c),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 20, color: c),
            const SizedBox(width: 6),
            Text(label, style: TextStyle(color: c, fontWeight: FontWeight.w500)),
          ],
        ),
      ),
    );
  }
}
