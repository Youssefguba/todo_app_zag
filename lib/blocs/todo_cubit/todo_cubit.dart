import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../models/todo_item.dart';

part 'todo_state.dart';

// TodoCubit = Logic
class TodoCubit extends Cubit<TodoState> {
  TodoCubit() : super(TodoInitial());

  final List<TodoItem> _todos = [];

  // List<TodoItem> get todos => _todos;

  final notesTextEditingController = TextEditingController();

  // Add
  void addTodo() {
    final title = notesTextEditingController.text;
    if (title.trim().isEmpty) return;

    final nowTime = DateTime.now().toUtc().microsecondsSinceEpoch;

    final newTodo = TodoItem(title: title, id: nowTime);

    _todos.add(newTodo);
    emit(TodoSuccess(_todos));
  }

  // Remove
  void removeTodo(int id) {
    _todos.removeWhere((item) => item.id == id);

    emit(TodoSuccess(_todos));
  }

  // Mark as Completed
  void toggleCompleted(int id) {
    final item = _todos.firstWhere((item) => item.id == id);

    item.isChecked = !item.isChecked;

    emit(TodoSuccess(_todos));
  }
}
