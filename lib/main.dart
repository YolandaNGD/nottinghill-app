import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'data/scene_repository.dart';
import 'services/progress_service.dart';
import 'services/audio_service.dart';
import 'utils/constants.dart';
import 'screens/home_screen.dart';
import 'screens/scene_list_screen.dart';
import 'screens/profile_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const NottingHillApp());
}

class NottingHillApp extends StatelessWidget {
  const NottingHillApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider(create: (_) => SceneRepository()),
        Provider(create: (_) => AudioService()),
        ChangeNotifierProvider(create: (_) => ProgressService()),
      ],
      child: MaterialApp(
        title: AppStrings.appName,
        theme: AppTheme.theme,
        debugShowCheckedModeBanner: false,
        initialRoute: '/',
        onGenerateRoute: (settings) {
          switch (settings.name) {
            case '/':
              return MaterialPageRoute(
                builder: (_) => const HomeScreen(),
              );
            case '/scenes':
              return MaterialPageRoute(
                builder: (_) => const SceneListScreen(),
              );
            case '/profile':
              return MaterialPageRoute(
                builder: (_) => const ProfileScreen(),
              );
            default:
              return MaterialPageRoute(
                builder: (_) => const HomeScreen(),
              );
          }
        },
      ),
    );
  }
}
