class TodoModel {
  final String title;
  bool isDone;

  TodoModel({
    required this.title,
    this.isDone = false,
  });

  Map<String, dynamic> toMap() {
    return {
      "title": title,
      "isDone": isDone,
    };
  }

  factory TodoModel.fromMap(Map map) {
    return TodoModel(
      title: map["title"],
      isDone: map["isDone"],
    );
  }
}
