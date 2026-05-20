import 'package:flutter/material.dart';
import '../utils/constants.dart';

class AppProgressBar extends StatelessWidget {
  final double progress;
  final double height;

  const AppProgressBar({
    super.key,
    required this.progress,
    this.height = 8,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(height / 2),
      child: LinearProgressIndicator(
        value: progress.clamp(0.0, 1.0),
        backgroundColor: Colors.grey[200],
        valueColor: const AlwaysStoppedAnimation<Color>(AppColors.success),
        minHeight: height,
      ),
    );
  }
}
