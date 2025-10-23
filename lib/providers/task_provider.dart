
import 'package:flutter/foundation.dart';
import '../models/task_model.dart';

class TaskProvider extends ChangeNotifier {
  final List<Task> _tasks = [];

  // Getter to access task list
  List<Task> get tasks => List.unmodifiable(_tasks);

  // Add a new task
  void addTask(String title, String description) {
    if (title.isEmpty) {
      throw Exception('Task title cannot be empty');
    }
    _tasks.add(Task(title, description));
    notifyListeners();
  }

  // Remove a task
  void removeTask(Task task) {
    _tasks.remove(task);
    notifyListeners();
  }

  // Toggle completion
  void toggleTask(Task task) {
    final index = _tasks.indexOf(task);
    if (index != -1) {
      task.isCompleted = !task.isCompleted; // using setter here
      notifyListeners();
    }
  }

  void editTask(Task task, String newTitle, String newDesc) {
    final index = _tasks.indexOf(task);
    if (index != -1) {
      task.title = newTitle;        // Setter validates
      task.description = newDesc;   // Setter trims/cleans
      notifyListeners();
    }
  }

  // Computed getter: completed count
  int get completedCount =>
      _tasks.where((task) => task.isCompleted).length;

  // Computed getter: pending count
  int get pendingCount =>
      _tasks.where((task) => !task.isCompleted).length;
}
