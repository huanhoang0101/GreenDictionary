
import 'package:flutter/material.dart';

import 'core/localization/app_language.dart';
import 'features/home/pages/app_shell.dart';
import 'core/config/supabase_config.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: '.env');
  // Khởi tạo Supabase
  await SupabaseConfig.initialize();
  await initializeAppLanguage();

  runApp(const JapaneseDictionaryApp());
}

class JapaneseDictionaryApp extends StatelessWidget {
  const JapaneseDictionaryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: appLanguage,
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Nihongo Dictionary',

          theme: ThemeData(
            primaryColor: const Color(0xFF35A995),
            scaffoldBackgroundColor: const Color(0xFFF7F9FA),
            fontFamily: 'Arial',
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFF35A995),
            ),
          ),

          home: const AppShell(),
        );
      },
    );
  }
}
