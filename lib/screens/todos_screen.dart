import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_bloc_practice/blocs/todos/todos_bloc.dart';
import 'package:flutter_bloc_practice/models/todo_model.dart';
import 'package:uuid/uuid.dart';

class TodosScreen extends StatelessWidget {
  const TodosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController controller = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text('Todos')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: controller,
                    decoration: const InputDecoration(labelText: 'Enter todo'),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.add),
                  onPressed: () {
                    if (controller.text.isEmpty) {
                      ScaffoldMessenger.of(context).clearSnackBars();
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Please enter a todo'),
                        ),
                      );
                      return;
                    }
                    final newTodo = TodoModel(
                      id: const Uuid().v4(),
                      todo: controller.text,
                      isComplete: false,
                    );
                    context.read<TodosBloc>().add(AddTodo(newTodo));
                    controller.clear();
                  },
                ),
              ],
            ),
          ),
          Expanded(
            child: BlocBuilder<TodosBloc, List<TodoModel>>(
              builder: (context, todos) {
                if (todos.isEmpty) {
                  return const Center(child: Text('No todos added yet.'));
                }
                return ListView.builder(
                  itemCount: todos.length,
                  itemBuilder: (context, index) {
                    final todo = todos[index];
                    return ListTile(
                      title: Text(todo.todo,
                          style: TextStyle(
                              decoration: todo.isComplete
                                  ? TextDecoration.lineThrough
                                  : null)),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Checkbox(
                            value: todo.isComplete,
                            onChanged: (_) {
                              context
                                  .read<TodosBloc>()
                                  .add(MarkAsDone(todo.id));
                            },
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete),
                            onPressed: () {
                              context
                                  .read<TodosBloc>()
                                  .add(RemoveTodo(todo.id));
                            },
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
            ),
          ),
          ElevatedButton(
            onPressed: () {
              context.read<TodosBloc>().add(RemoveAllTodos());
            },
            child: const Text('Clear All Todos'),
          ),
        ],
      ),
    );
  }
}
