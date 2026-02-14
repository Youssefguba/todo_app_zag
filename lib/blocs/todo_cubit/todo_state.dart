part of 'todo_cubit.dart';


// Polymorphism
@immutable
sealed class TodoState {}

// States [Initial, Loading, Success, Failed]
final class TodoInitial extends TodoState {}

final class TodoLoading extends TodoState {}

final class TodoSuccess extends TodoState {
  final List<TodoItem> todos;

  TodoSuccess(this.todos);
}

final class TodoFailed extends TodoState {}


