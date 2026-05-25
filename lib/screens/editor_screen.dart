// Импорт Flutter
import 'package:flutter/material.dart';

// Импорт моделей фигур
import '../models/circle_shape.dart';
import '../models/group_shape.dart';
import '../models/rectangle_shape.dart';
import '../models/shape.dart';

// Импорт painter
import '../painter/shape_painter.dart';

/// Главный экран редактора фигур
class EditorScreen extends StatefulWidget {
  const EditorScreen({super.key});

  @override
  State<EditorScreen> createState() => _EditorScreenState();
}

class _EditorScreenState extends State<EditorScreen> {

  /// Список всех фигур
  final List<Shape> _shapes = [];

  /// Переменная для хранения группы
  GroupShape? _group;

  /// Метод добавления круга
  void addCircle() {
    setState(() {

      // Добавляем новый круг
      _shapes.add(
        CircleShape(
          x: 100,
          y: 100,
          radius: 40,
        ),
      );
    });
  }

  /// Метод добавления прямоугольника
  void addRectangle() {
    setState(() {

      // Добавляем прямоугольник
      _shapes.add(
        RectangleShape(
          x: 200,
          y: 200,
          width: 100,
          height: 60,
        ),
      );
    });
  }

  /// Метод создания группы
  void createGroup() {
    setState(() {

      // Создаем Composite-объект
      _group = GroupShape();

      // Добавляем все фигуры в группу
      for (final shape in _shapes) {
        _group!.add(shape);
      }

      // Очищаем старый список
      _shapes.clear();

      // Добавляем группу как один объект
      _shapes.add(_group!);
    });
  }

  /// Метод перемещения группы
  void moveGroup() {
    setState(() {

      // Перемещаем всю группу
      _group?.move(30, 20);
    });
  }

  /// Очистка экрана
  void clearShapes() {
    setState(() {

      // Удаляем все фигуры
      _shapes.clear();

      // Сбрасываем группу
      _group = null;
    });
  }

  /// Универсальная кнопка
  Widget buildButton(
    String text,
    VoidCallback onPressed,
  ) {
    return ElevatedButton(
      onPressed: onPressed,
      child: Text(text),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
        backgroundColor: Colors.grey[200],
      /// Верхняя панель приложения
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        title: const Text(
          'Composite Shape Editor',
        ),
      ),

      /// Основное содержимое
      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [

            // Панель кнопок
            Wrap(
              spacing: 10,
              runSpacing: 10,
              alignment: WrapAlignment.center,

              children: [
                buildButton('Add Circle', addCircle),

                buildButton('Add Rectangle', addRectangle),

                buildButton('Create Group', createGroup),

                buildButton('Move Group', moveGroup),

                buildButton('Clear', clearShapes),
              ],
            ),

            const SizedBox(height: 20),

            // Область рисования
            Expanded(
              child: DecoratedBox(

                decoration: BoxDecoration(
                  color: Colors.white,

                  borderRadius: BorderRadius.circular(16),

                  border: Border.all(
                    color: Colors.grey,
                    width: 2,
                  ),

                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 10,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),

                child: Padding(
                  padding: const EdgeInsets.all(10),

                  child: CustomPaint(
                    painter: ShapePainter(_shapes),

                    child: const SizedBox.expand(),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}