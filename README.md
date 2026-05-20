# 诺丁山口语教练

跟着电影《诺丁山》吼英语 — Li Yang Crazy English 教学法

## 项目简介

基于经典电影《诺丁山》（Notting Hill），运用李阳疯狂英语教学法，逐句深入剖析电影台词，帮助学习者通过跟读、录音对比、发音评测等方式快速提升英语口语。

- 41 个场景，991 句台词
- 每句台词包含：词汇讲解、发音技巧、文化背景
- 支持跟读录音、回放对比
- 学习进度追踪、连续打卡

## 技术栈

- **Flutter** 3.x（跨平台：iOS / Android）
- **Provider** 状态管理
- **SharedPreferences** 本地进度持久化
- **audioplayers** 音频播放
- **record** 录音

## 项目结构

```
lib/
├── main.dart                    # 入口，Provider 配置
├── data/
│   └── scene_repository.dart    # JSON 数据加载
├── models/
│   ├── scene.dart               # 场景模型
│   ├── sentence.dart            # 句子模型
│   └── user_progress.dart       # 用户进度模型
├── screens/
│   ├── home_screen.dart         # 首页
│   ├── scene_list_screen.dart   # 场景列表
│   ├── scene_detail_screen.dart # 场景详情
│   ├── study_screen.dart        # 学习页（核心）
│   └── profile_screen.dart      # 个人中心
├── services/
│   ├── audio_service.dart       # 音频播放/录音
│   └── progress_service.dart    # 进度管理
├── utils/
│   └── constants.dart           # 颜色、主题、字符串
└── widgets/
    ├── progress_bar.dart        # 进度条
    ├── sentence_card.dart       # 句子卡片
    └── teaching_note_widget.dart# 教学讲解
```

## 快速开始

### 前置要求

- Flutter SDK >= 3.0.0
- Dart SDK >= 3.0.0

### 安装运行

```bash
# 1. 进入项目目录
cd nottinghill_app

# 2. 安装依赖
flutter pub get

# 3. 运行（连接设备或启动模拟器）
flutter run
```

### 构建 APK

```bash
flutter build apk --release
```

## 数据来源

所有台词讲解内容由 AI 基于 Li Yang Crazy English 教学法生成，从 41 个场景文档中提取并结构化存储为 JSON。

## 后续计划

- [ ] AI 发音评分（语音识别）
- [ ] AI 对话模拟（与电影角色对话）
- [ ] 社区打卡分享
- [ ] 音频文件嵌入
- [ ] 后台服务（Firebase）
- [ ] 内购解锁
