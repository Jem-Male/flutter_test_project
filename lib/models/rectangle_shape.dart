// Импорт Flutter
import 'package:flutter/material.dart';

// Импорт интерфейса Shape
import 'shape.dart';

/// Класс RectangleShape представляет прямоугольник.
///
/// Это также Leaf-объект паттерна Composite.
class RectangleShape implements Shape {

  /// Координата X
  double x;

  /// Координата Y
  double y;

  /// Ширина прямоугольника
  double width;

  /// Высота прямоугольника
  double height;

  /// Конструктор класса
  RectangleShape({
    required this.x,
    required this.y,
    required this.width,
    required this.height,
  });

  /// Метод draw рисует прямоугольник
  @override
  void draw(Canvas canvas) {

    // Настройка цвета
    final paint = Paint()

      // Красный цвет прямоугольника
      ..color = Colors.red;

    // Рисование прямоугольника
    canvas.drawRect(

      // Создание объекта Rect
      Rect.fromLTWH(
        x,
        y,
        width,
        height,
      ),

      // Настройки Paint
      paint,
    );
  }

  /// Метод move перемещает прямоугольник
  @override
  void move(double dx, double dy) {

    // Изменяем координаты
    x += dx;
    y += dy;
  }
}