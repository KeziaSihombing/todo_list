import 'package:flutter/material.dart';
import 'package:todo_list/models/todo.dart';


class TodoProvider extends ChangeNotifier {
  final List<Todo> _tasks = [
    Todo(id: 1, title: 'Learn Flutter', isCompleted: true),
  ];

  List<Todo> get tasks => _tasks;
  int _nextId = 2;

  void addTodo(String title) {
    _tasks.add(
      Todo(id: _nextId++, title: title, isCompleted: false)
    );
    notifyListeners();
  }

  void removeTodo(int id) {
    _tasks.removeWhere((task) => task.id == id);
    notifyListeners();
  }

  void toggleDone(int id) {
    final task = _tasks.firstWhere((task) => task.id == id);
    task.isDone();
    notifyListeners();
  }
}
