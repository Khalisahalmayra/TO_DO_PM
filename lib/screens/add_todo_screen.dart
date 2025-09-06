import 'package:flutter/material.dart';

class AddTodoScreen extends StatefulWidget {
  const AddTodoScreen({super.key});

  @override
  State<AddTodoScreen> createState() => _AddTodoScreenState();
}

class _AddTodoScreenState extends State<AddTodoScreen> {
  final _controller = TextEditingController();

  void _submit() {
    final text = _controller.text;
    if (text.trim().isEmpty) return;

    // TODO: nanti sambungin ke Provider
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("To-do ditambahkan: $text")),
    );

    Navigator.pop(context); // kembali ke layar sebelumnya
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tambah To-do")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: "Judul To-do",
                border: OutlineInputBorder(),
              ),
              onSubmitted: (_) => _submit(), // enter langsung submit
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: _submit,
              icon: const Icon(Icons.check),
              label: const Text("Tambah"),
            ),
          ],
        ),
      ),
    );
  }
}
