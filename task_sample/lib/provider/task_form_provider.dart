import 'package:flutter/material.dart';
import '../model/task.dart';

class TaskFormProvider extends ChangeNotifier {
  String title = "" ;
  String description = "";
  DateTime? dueDate;

  void setTask(Task? task) {
    if (task != null) {
      title = task.title;
      description = task.description;
      dueDate = task.dueDate;
      notifyListeners();
    }
  }

  void setTitle(String value) {
    title = value;
    notifyListeners();
  }

  void setDescription(String value) {
    description = value;
    notifyListeners();
  }

  void setDueDate(DateTime? value) {
    dueDate = value;
    notifyListeners();
  }
  void loadTask(Task? task) {
    if (task != null) {
      title = task.title;
      description = task.description;
      dueDate = task.dueDate;
    } else {
      title = '';
      description = '';
      dueDate = null;
    }
  }
}
