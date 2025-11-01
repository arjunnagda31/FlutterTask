
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../model/task.dart';

enum TaskFilter { all, completed, pending }
enum TaskSort { none, dueDateAsc, dueDateDesc }

class TaskProvider extends ChangeNotifier {
  List<Task> _tasks = [];
  TaskFilter _filter = TaskFilter.all;
  TaskSort _sort = TaskSort.none;

  Future<void> loadTasks() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString('tasks');
    if (data != null) {
      _tasks = (json.decode(data) as List).map((e) => Task.fromJson(e)).toList();
      notifyListeners();
    }
  }

  Future<void> saveTasks() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('tasks', json.encode(_tasks.map((e) => e.toJson()).toList()));
  }

  void addTask(String title, String description, DateTime? dueDate) {
    _tasks.add(Task(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      description: description,
      isCompleted: false,
      dueDate: dueDate,
    ));
    saveTasks();
    notifyListeners();
  }

  void updateTask(String id, String title, String description, DateTime? dueDate) {
    final index = _tasks.indexWhere((task) => task.id == id);
    _tasks[index] = Task(
      id: id,
      title: title,
      description: description,
      isCompleted: _tasks[index].isCompleted,
      dueDate: dueDate,
    );
    saveTasks();
    notifyListeners();
  }

  void toggleStatus(String id) {
    final index = _tasks.indexWhere((task) => task.id == id);
    final task = _tasks[index];
    _tasks[index] = Task(
      id: task.id,
      title: task.title,
      description: task.description,
      isCompleted: !task.isCompleted,
      dueDate: task.dueDate,
    );
    saveTasks();
    notifyListeners();
  }

  void deleteTask(String id) {
    _tasks.removeWhere((task) => task.id == id);
    saveTasks();
    notifyListeners();
  }

  List<Task> get tasks {
    List<Task> filtered = [];
    // Filtering
    switch (_filter) {
      case TaskFilter.completed:
        filtered = _tasks.where((t) => t.isCompleted).toList();
        break;
      case TaskFilter.pending:
        filtered = _tasks.where((t) => !t.isCompleted).toList();
        break;
      default:
        filtered = [..._tasks];
    }

    // Sorting
    switch (_sort) {
      case TaskSort.dueDateAsc:
        filtered.sort((a, b) => (a.dueDate ?? DateTime.now())
            .compareTo(b.dueDate ?? DateTime.now()));
        break;
      case TaskSort.dueDateDesc:
        filtered.sort((a, b) => (b.dueDate ?? DateTime.now())
            .compareTo(a.dueDate ?? DateTime.now()));
        break;
      default:
    }

    return filtered;
  }

  void setFilter(TaskFilter filter) {
    _filter = filter;
    notifyListeners();
  }

  void setSort(TaskSort sort) {
    _sort = sort;
    notifyListeners();
  }
}
