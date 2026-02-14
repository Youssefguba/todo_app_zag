import 'package:todo_app_zag/models/todo_item.dart';

class TodoState {
  final List<TodoItem> todos;

  const TodoState({this.todos = const []});

  TodoState copyWith({List<TodoItem>? todos}) {
    return TodoState(todos: todos ?? this.todos);
  }
}
