import 'package:flutter/material.dart';
import '../models/sentence.dart';
import '../utils/constants.dart';
import 'teaching_note_widget.dart';

class SentenceCard extends StatefulWidget {
  final Sentence sentence;
  final int index;
  final bool isCompleted;
  final VoidCallback? onPlayOriginal;
  final VoidCallback? onStartRecording;
  final VoidCallback? onPlayRecording;
  final bool isRecording;
  final bool hasRecording;

  const SentenceCard({
    super.key,
    required this.sentence,
    required this.index,
    this.isCompleted = false,
    this.onPlayOriginal,
    this.onStartRecording,
    this.onPlayRecording,
    this.isRecording = false,
    this.hasRecording = false,
  });

  @override
  State<SentenceCard> createState() => _SentenceCardState();
}

class _SentenceCardState extends State<SentenceCard> {
  bool _showTranslation = false;

  @override
  Widget build(BuildContext context) {
    final s = widget.sentence;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(s),
            const Divider(height: 16),
            _buildEnglishText(s),
            if (_showTranslation) _buildTranslation(s),
            const SizedBox(height: 8),
            TeachingNoteWidget(
              vocab: s.vocab,
              pron: s.pron,
              culture: s.culture,
            ),
            const SizedBox(height: 12),
            _buildAudioButtons(),
            if (widget.isCompleted)
              const Padding(
                padding: EdgeInsets.only(top: 8),
                child: Row(
                  children: [
                    Icon(Icons.check_circle,
                        size: 16, color: AppColors.success),
                    SizedBox(width: 4),
                    Text(
                      AppStrings.completed,
                      style: TextStyle(
                        color: AppColors.success,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(Sentence s) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          '#${s.sentenceNumber}',
          style: const TextStyle(
            color: AppColors.primaryLight,
            fontWeight: FontWeight.bold,
            fontSize: 13,
          ),
        ),
        GestureDetector(
          onTap: () => setState(() => _showTranslation = !_showTranslation),
          child: Icon(
            _showTranslation ? Icons.translate : Icons.translate_outlined,
            color: AppColors.primaryLight,
            size: 22,
          ),
        ),
      ],
    );
  }

  Widget _buildEnglishText(Sentence s) {
    return Text(
      s.en,
      style: const TextStyle(
        fontSize: 17,
        fontWeight: FontWeight.w600,
        height: 1.4,
        color: AppColors.dark,
      ),
    );
  }

  Widget _buildTranslation(Sentence s) {
    return Padding(
      padding: const EdgeInsets.only(top: 6),
      child: Text(
        s.cn,
        style: TextStyle(
          fontSize: 15,
          color: Colors.grey[600],
          height: 1.4,
        ),
      ),
    );
  }

  Widget _buildAudioButtons() {
    return Row(
      children: [
        _AudioButton(
          icon: Icons.volume_up,
          label: AppStrings.playOriginal,
          onTap: widget.onPlayOriginal,
        ),
        const SizedBox(width: 8),
        _AudioButton(
          icon: widget.isRecording ? Icons.stop : Icons.mic,
          label: widget.isRecording ? '停止' : AppStrings.record,
          color: widget.isRecording ? AppColors.accent : null,
          onTap: widget.onStartRecording,
        ),
        if (widget.hasRecording) ...[
          const SizedBox(width: 8),
          _AudioButton(
            icon: Icons.play_arrow,
            label: AppStrings.playRecording,
            onTap: widget.onPlayRecording,
          ),
        ],
      ],
    );
  }
}

class _AudioButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color? color;
  final VoidCallback? onTap;

  const _AudioButton({
    required this.icon,
    required this.label,
    this.color,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          border: Border.all(color: color ?? AppColors.primaryLight),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 16, color: color ?? AppColors.primaryLight),
            const SizedBox(width: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                color: color ?? AppColors.primaryLight,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
