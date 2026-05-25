// Импорт Flutter для работы с графикой
import 'package:flutter/material.dart';

// Импорт общего интерфейса Shape
import 'shape.dart';

/// Класс CircleShape представляет обычную фигуру.
///
/// В паттерне Composite это Leaf-объект.
/// Leaf — это конечный объект,
/// который не содержит других объектов внутри себя.
class CircleShape implements Shape {

  /// Координата X центра круга
  double x;

  /// Координата Y центра круга
  double y;

  /// Радиус круга
  double radius;

  /// Конструктор класса CircleShape
  CircleShape({
    required this.x,
    required this.y,
    required this.radius,
  });

  /// Метод draw рисует круг на Canvas
  @override
  void draw(Canvas canvas) {

    // Создаем объект Paint для настройки цвета
    final paint = Paint()

      // Цвет круга
      ..color = Colors.blue;

    // Рисуем круг
    canvas.drawCircle(

      // Координаты центра круга
      Offset(x, y),

      // Радиус круга
      radius,

      // Настройки рисования
      paint,
    );
  }

  /// Метод move перемещает фигуру
  @override
  void move(double dx, double dy) {

    // Смещаем фигуру по оси X
    x += dx;

    // Смещаем фигуру по оси Y
    y += dy;
  }
}