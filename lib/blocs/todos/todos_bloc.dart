import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_bloc_practice/models/todo_model.dart';

abstract class TodosEvent {}

class AddTodo extends TodosEvent {
  final TodoModel todo;
  AddTodo(this.todo);
}

class RemoveTodo extends TodosEvent {
  final String id;
  RemoveTodo(this.id);
}

class RemoveAllTodos extends TodosEvent {}

class MarkAsDone extends TodosEvent {
  final String id;
  MarkAsDone(this.id);
}

class TodosBloc extends Bloc<TodosEvent, List<TodoModel>> {
  TodosBloc() : super([]) {
    on<AddTodo>((event, emit) {
      // Add a new todo item
      emit([...state, event.todo]);
    });

    on<RemoveTodo>((event, emit) {
      // Remove a todo item by ID
      emit(state.where((todo) => todo.id != event.id).toList());
    });

    on<RemoveAllTodos>((event, emit) {
      // Clear all todos
      emit([]);
    });

    on<MarkAsDone>((event, emit) {
      // Mark a todo item as done by toggling the `isComplete` field
      emit(state.map((todo) {
        if (todo.id == event.id) {
          return TodoModel(id: todo.id, todo: todo.todo, isComplete: true);
        }
        return todo;
      }).toList());
    });
  }
}
