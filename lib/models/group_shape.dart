// Импорт Flutter
import 'package:flutter/material.dart';

// Импорт интерфейса Shape
import 'shape.dart';

/// Класс GroupShape представляет группу фигур.
///
/// Это главный Composite-объект.
///
/// Особенность Composite заключается в том,
/// что группа фигур также реализует интерфейс Shape.
///
/// Благодаря этому:
/// - одиночная фигура;
/// - группа фигур;
///
/// обрабатываются одинаково.
class GroupShape implements Shape {

  /// Список дочерних объектов.
  ///
  /// Внутри могут храниться:
  /// - CircleShape;
  /// - RectangleShape;
  /// - другие GroupShape.
  final List<Shape> children = [];

  /// Метод add добавляет фигуру в группу
  void add(Shape shape) {
    children.add(shape);
  }

  /// Метод draw рисует все фигуры группы
  @override
  void draw(Canvas canvas) {

    // Проходим по всем объектам
    for (final shape in children) {

      // Вызываем draw у каждого объекта
      shape.draw(canvas);
    }
  }

  /// Метод move перемещает всю группу
  @override
  void move(double dx, double dy) {

    // Проходим по всем фигурам группы
    for (final shape in children) {

      // Перемещаем каждую фигуру
      shape.move(dx, dy);
    }
  }
}