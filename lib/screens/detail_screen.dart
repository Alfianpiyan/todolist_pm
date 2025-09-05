import 'package:flutter/material.dart';
import '../models/todo.dart';

class DetailScreen extends StatelessWidget {
  final Todo todo;

  const DetailScreen({super.key, required this.todo});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Detail Todo")),
      body: Center(
        child: Text(
          todo.title,
          style: const TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}
