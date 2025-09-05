import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/todo_provider.dart';
import '../widgets/todo_item.dart';
import 'detail_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final todoProvider = context.watch<TodoProvider>();
    final controller = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text("To-Do List")),
      body: todoProvider.todos.isEmpty
          ? const Center(
              child: Text(
                "Belum ada tugas.\nTekan tombol + untuk menambah.",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.only(bottom: 80),
              itemCount: todoProvider.todos.length,
              itemBuilder: (context, index) {
                final todo = todoProvider.todos[index];
                return TodoItem(
                  todo: todo,
                  onToggle: () => todoProvider.toggleTodo(index),
                  onDelete: () => todoProvider.removeTodo(index),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => DetailScreen(todo: todo),
                      ),
                    );
                  },
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) => AlertDialog(
              title: const Text("Tambah Todo"),
              content: TextField(
                controller: controller,
                decoration: const InputDecoration(
                  hintText: "Judul todo",
                  border: OutlineInputBorder(),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text("Batal"),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.lightBlue,
                  ),
                  onPressed: () {
                    if (controller.text.trim().isNotEmpty) {
                      todoProvider.addTodo(controller.text);
                      controller.clear();
                      Navigator.pop(context);
                    }
                  },
                  child: const Text("Tambah"),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
