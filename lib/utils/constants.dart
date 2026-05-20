import 'package:flutter/material.dart';

class AppColors {
  static const primary = Color(0xFF1A5276);
  static const primaryLight = Color(0xFF2E86C1);
  static const accent = Color(0xFFE74C3C);
  static const dark = Color(0xFF2C3E50);
  static const gray = Color(0xFF777777);
  static const lightGray = Color(0xFFF5F5F5);
  static const white = Colors.white;
  static const success = Color(0xFF27AE60);
  static const gold = Color(0xFFF39C12);
  static const blueDoor = Color(0xFF2980B9);
}

class AppTheme {
  static ThemeData get theme {
    return ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        primary: AppColors.primary,
        secondary: AppColors.primaryLight,
      ),
      scaffoldBackgroundColor: AppColors.lightGray,
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      cardTheme: CardThemeData(
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryLight,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
          ),
        ),
      ),
    );
  }
}

class AppStrings {
  static const appName = '诺丁山口语教练';
  static const tagline = '跟着电影吼英语';
  static const startLearning = '开始学习';
  static const continueLearning = '继续学习';
  static const myProgress = '学习进度';
  static const completed = '已完成';
  static const sentences = '句';
  static const record = '录音';
  static const playOriginal = '播放原声';
  static const playRecording = '播放录音';
  static const vocab = '词汇';
  static const pronunciation = '发音';
  static const culture = '文化';
  static const sceneOf = '第';
  static const dailyStreak = '连续学习';
  static const days = '天';
}
