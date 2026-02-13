import 'package:flutter/material.dart';
import 'package:notification_settings/local_storage_service/hive_service.dart';
import 'package:notification_settings/models/todomodel.dart';
import 'package:notification_settings/providers/theme_provider.dart';
import 'package:provider/provider.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  final HiveService service = HiveService();
  final TextEditingController controller = TextEditingController();

  List<TodoModel> todos = [];

  @override
  void initState() {
    super.initState();
    service.loadTodos();
    todos = service.todos;
  }

  void addTodo() {
    service.addTodo(controller.text);
    controller.clear();
    setState(() {});
  }

  void toggle(int index) {
    service.toggleTodo(index);
    setState(() {});
  }

  void delete(int index) {
    service.deleteTodo(index);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Clean Todo App"),
        actions: [
          IconButton(
            onPressed: themeProvider.changeTheme,
            icon:
                themeProvider.themeData == ThemeMode.light
                    ? const Icon(Icons.dark_mode)
                    : const Icon(Icons.sunny),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              controller: controller,
              decoration: const InputDecoration(
                hintText: "Add task",
                border: OutlineInputBorder(),
              ),
            ),
          ),
          ElevatedButton(onPressed: addTodo, child: const Text("Add")),
          Expanded(
            child: ListView.builder(
              itemCount: todos.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(
                    todos[index].title,
                    style: TextStyle(
                      decoration:
                          todos[index].isDone
                              ? TextDecoration.lineThrough
                              : null,
                    ),
                  ),
                  trailing: Checkbox(
                    value: todos[index].isDone,
                    onChanged: (_) => toggle(index),
                  ),
                  onLongPress: () => delete(index),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.nat),
        onPressed: () {
          Navigator.pushNamed(context, '/test',arguments: "sabari");
          
        },
      ),
    );
  }
}
