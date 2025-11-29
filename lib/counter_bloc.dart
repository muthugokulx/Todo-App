import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';

//Simple to do model

class Todo {
  final String id;
  final String title;
  final bool completed;

  Todo({required this.id, required this.title, this.completed = false});

  Todo copywith({String? id, String? title, bool? completed}) {
    return Todo(
      id: id ?? this.id,
      title: title ?? this.title,
      completed: completed ?? this.completed,
    );
  }
}

//Events

abstract class TodoEvent {}

class AddTodo extends TodoEvent {
  final String title;
  AddTodo(this.title);
}

class ToggleTodo extends TodoEvent {
  final String id;
  ToggleTodo(this.id);
}

class DeleteTodo extends TodoEvent {
  final String id;
  DeleteTodo(this.id);
}

//State

class TodoState {
  final List<Todo> todos;
  TodoState({required this.todos});

  // convenience to create a copy with changed list
  TodoState copywith({List<Todo>? todos}) =>
      TodoState(todos: todos ?? this.todos);
}

class TodoBloc extends Bloc<TodoEvent, TodoState> {
  TodoBloc() : super(TodoState(todos: [])) {
    on<AddTodo>((event, emit) {
      if (event.title.trim().isEmpty) return;
      final newTodo = Todo(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        title: event.title.trim(),
      );
      final updated = List<Todo>.from(state.todos)..insert(0, newTodo);
      emit(state.copywith(todos: updated));
    });

    //Toggle to Complete
    on<ToggleTodo>((event, emit) {
      final updated = state.todos.map((t) {
        if (t.id == event.id) return t.copywith(completed: !t.completed);
        return t;
      }).toList();
      emit(state.copywith(todos: updated));
    });

    on<DeleteTodo>((event, emit) {
      final updated = state.todos.where((t) => t.id != event.id).toList();
      emit(state.copywith(todos: updated));
    });
  }
}
