import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/todo_provider.dart';
import '../widgets/todo_item.dart';
import 'add_todo_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final todos = context.watch<TodoProvider>().todos;

    return Scaffold(
      appBar: AppBar(title: const Text("Mini To-do")),
      body: todos.isEmpty
          ? const Center(child: Text("Belum ada to-do"))
          : ListView.builder(
              itemCount: todos.length,
              itemBuilder: (ctx, i) => TodoItem(todo: todos[i]),
            ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (ctx) => const AddTodoScreen(),
            ),
          );
        },
      ),
    );
  }
}
