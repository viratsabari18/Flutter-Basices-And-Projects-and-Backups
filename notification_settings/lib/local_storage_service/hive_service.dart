import 'package:hive/hive.dart';
import 'package:notification_settings/models/todomodel.dart';

class HiveService {
  final Box box = Hive.box('my-todo');

  List<TodoModel> todos = [];

  void loadTodos() {
    final rawData = box.get("todoList");

    if (rawData == null) {
      todos = [TodoModel(title: "Eat"), TodoModel(title: "Sleep")];
      saveTodos();
    } else {
      todos = List.from(rawData).map((e) => TodoModel.fromMap(e)).toList();
    }
  }

  void addTodo(String title) {
    todos.add(TodoModel(title: title));
    saveTodos();
  }

  void toggleTodo(int index) {
    todos[index].isDone = !todos[index].isDone;
    saveTodos();
  }

  void deleteTodo(int index) {
    todos.removeAt(index);
    saveTodos();
  }

  void saveTodos() {
    box.put("todoList", todos.map((e) => e.toMap()).toList());
  }
}
