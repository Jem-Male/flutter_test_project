// Импорт Flutter
import 'package:flutter/material.dart';

// Импорт интерфейса Shape
import '../models/shape.dart';

/// ShapePainter отвечает за отображение фигур.
///
/// Он используется вместе с CustomPaint.
class ShapePainter extends CustomPainter {

  /// Список фигур для отображения
  final List<Shape> shapes;

  /// Конструктор
  ShapePainter(this.shapes);

  /// Метод paint автоматически вызывается Flutter
  /// при необходимости перерисовки экрана.
  @override
  void paint(Canvas canvas, Size size) {

    // Проходим по всем фигурам
    for (final shape in shapes) {

      // Рисуем каждую фигуру
      shape.draw(canvas);
    }
  }

  /// Метод определяет,
  /// нужно ли перерисовывать экран.
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {

    // Всегда обновляем экран
    return true;
  }
}