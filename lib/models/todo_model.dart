import 'package:uuid/uuid.dart';

class TodoModel {
  String id;
  String todo;
  bool isComplete;

  TodoModel({required this.id, required this.todo, required this.isComplete});

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'todo': todo,
      'isComplete': isComplete,
    };
  }

  factory TodoModel.fromJson(Map<String, dynamic> json) {
    return TodoModel(
      id: json['id'],
      todo: json['todo'],
      isComplete: json['isComplete'],
    );
  }
}
