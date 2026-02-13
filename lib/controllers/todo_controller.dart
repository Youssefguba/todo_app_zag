// Add
// Remove
// Check
// Filteration

// 1. Separation of Concern (UI / Logic)

import 'package:flutter/widgets.dart';
import 'package:todo_app_zag/models/todo_item.dart';

// Provider
class TodoController extends ChangeNotifier {
  final List<TodoItem> _todos = [];

  List<TodoItem> get todos => _todos;

  final notesTextEditingController = TextEditingController();

  // Add
  void addTodo() {
    final title = notesTextEditingController.text;
    if (title.trim().isEmpty) return;

    final nowTime = DateTime.now().toUtc().microsecondsSinceEpoch;

    final newTodo = TodoItem(title: title, id: nowTime);

    _todos.add(newTodo);

    // setState
    notifyListeners();
  }

  // Remove
  void removeTodo(int id) {
    _todos.removeWhere((item) => item.id == id);

    print('GUBA :: todos list $_todos');

    notifyListeners();
  }

  // Mark as Completed
  void toggleCompleted(int id) {
    final item = _todos.firstWhere((item) => item.id == id);

    item.isChecked = !item.isChecked;

    // setState
    notifyListeners();
  }
}
