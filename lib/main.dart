import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'package:flutter_student_data/models/note_model.dart';
import 'package:flutter_student_data/screens/splash_screen.dart';
import 'package:flutter_student_data/theme_widgets/dark_theme.dart';
import 'package:flutter_student_data/theme_widgets/light_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();

  Hive.registerAdapter(NoteModelAdapter());

  await Hive.openBox<NoteModel>("notesBox");

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      theme: AppLightTheme.lightTheme,

      darkTheme: AppDarkTheme.darkTheme,

      themeMode: ThemeMode.light,

      home: const SplashScreen(),
    );
  }
}
