// Add
// Remove
// Check
// Filteration

// 1. Separation of Concern (UI / Logic)

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_app_zag/controllers/todo_state.dart';
import 'package:todo_app_zag/models/todo_item.dart';

// Cubit
class TodoCubit extends Cubit<TodoState> {
  TodoCubit() : super(const TodoState());

  // Add
  void addTodo(String title) {
    if (title.trim().isEmpty) return;

    final nowTime = DateTime.now().toUtc().microsecondsSinceEpoch;

    final newTodo = TodoItem(title: title, id: nowTime);

    final updatedTodos = List<TodoItem>.from(state.todos)..add(newTodo);

    emit(TodoState(todos: updatedTodos));
  }

  // Remove
  void removeTodo(int id) {
    final updatedTodos = List<TodoItem>.from(state.todos)
      ..removeWhere((item) => item.id == id);

    emit(TodoState(todos: updatedTodos));
  }

  // Mark as Completed
  void toggleCompleted(int id) {
    final updatedTodos = state.todos.map((item) {
      if (item.id == id) {
        return TodoItem(title: item.title, id: item.id, isChecked: !item.isChecked);
      }
      return item;
    }).toList();

    emit(TodoState(todos: updatedTodos));
  }
}
