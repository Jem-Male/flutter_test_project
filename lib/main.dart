// Импорт Flutter
import 'package:flutter/material.dart';

// Импорт главного экрана
import 'screens/editor_screen.dart';

/// Главная функция запуска приложения
void main() {

  // Запуск Flutter приложения
  runApp(const MyApp());
}

/// Главный класс приложения
class MyApp extends StatelessWidget {

  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    return MaterialApp(

      // Убираем debug banner
      debugShowCheckedModeBanner: false,

      // Главный экран приложения
      home: const EditorScreen(),
    );
  }
}