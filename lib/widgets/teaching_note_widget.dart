import 'package:flutter/material.dart';
import '../utils/constants.dart';

class TeachingNoteWidget extends StatefulWidget {
  final String vocab;
  final String pron;
  final String culture;

  const TeachingNoteWidget({
    super.key,
    required this.vocab,
    required this.pron,
    required this.culture,
  });

  @override
  State<TeachingNoteWidget> createState() => _TeachingNoteWidgetState();
}

class _TeachingNoteWidgetState extends State<TeachingNoteWidget> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final hasContent = widget.vocab.isNotEmpty ||
        widget.pron.isNotEmpty ||
        widget.culture.isNotEmpty;

    if (!hasContent) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: () => setState(() => _expanded = !_expanded),
          child: Row(
            children: [
              const Icon(Icons.lightbulb_outline,
                  size: 18, color: AppColors.gold),
              const SizedBox(width: 6),
              Text(
                _expanded ? '收起讲解' : '查看讲解',
                style: const TextStyle(
                  color: AppColors.gold,
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
              Icon(
                _expanded ? Icons.expand_less : Icons.expand_more,
                size: 20,
                color: AppColors.gold,
              ),
            ],
          ),
        ),
        if (_expanded) ...[
          const SizedBox(height: 8),
          if (widget.vocab.isNotEmpty)
            _buildSection(AppStrings.vocab, widget.vocab, Icons.menu_book),
          if (widget.pron.isNotEmpty)
            _buildSection(
                AppStrings.pronunciation, widget.pron, Icons.record_voice_over),
          if (widget.culture.isNotEmpty)
            _buildSection(
                AppStrings.culture, widget.culture, Icons.public),
        ],
      ],
    );
  }

  Widget _buildSection(String title, String content, IconData icon) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.lightGray,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 16, color: AppColors.primaryLight),
              const SizedBox(width: 4),
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                  color: AppColors.dark,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            content,
            style: const TextStyle(fontSize: 14, height: 1.5),
          ),
        ],
      ),
    );
  }
}
