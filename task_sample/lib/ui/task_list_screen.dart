import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:provider/provider.dart';
import '../provider/task_form_provider.dart';
import '../provider/task_provider.dart';
import 'add_task_screen.dart';

class TaskListScreen extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<TaskProvider>(context);
    print("call add task");
    return Scaffold(
      appBar: AppBar(title: Text('Task List',style: TextStyle(color: Colors.white),),backgroundColor: Colors.deepOrangeAccent,
        actions: [
          // Filter Menu
          PopupMenuButton(
            icon: Icon(Icons.filter_list,color: Colors.white,),
            onSelected: (value) => provider.setFilter(value),
            itemBuilder: (_) => [
              PopupMenuItem(value: TaskFilter.all, child: Text("All")),
              PopupMenuItem(value: TaskFilter.completed, child: Text("Completed")),
              PopupMenuItem(value: TaskFilter.pending, child: Text("Pending")),
            ],
          ),

          // Sort Menu
          PopupMenuButton(
            icon: Icon(Icons.sort,color: Colors.white,),
            onSelected: (value) => provider.setSort(value),
            itemBuilder: (_) => [
              PopupMenuItem(value: TaskSort.none, child: Text("Default")),
              PopupMenuItem(value: TaskSort.dueDateAsc, child: Text("Due Date ↑")),
              PopupMenuItem(value: TaskSort.dueDateDesc, child: Text("Due Date ↓")),
            ],
          ),
        ],

      ),
      body: provider.tasks.isEmpty
          ? Center(child: Text('No Tasks Found'))
          : ListView.builder(
        itemCount: provider.tasks.length,
        itemBuilder: (context, index) {
          final task = provider.tasks[index];
          return ListTile(
            title: Text(task.title ?? ""),
            subtitle: Text('${task.description}\nDue: ${task.dueDate != null ? task.dueDate!.toLocal().toString().split(' ')[0] : 'Not Set'}'),
            isThreeLine: true,
            leading: Checkbox(
              value: task.isCompleted,
              onChanged: (_) => provider.toggleStatus(task.id),
            ),
            trailing: Row(mainAxisSize: MainAxisSize.min, children: [
              IconButton(
                icon: Icon(Icons.edit),
                onPressed: () {
                  print(task.title);

                  print(task.description);
                  Get.to(() => ChangeNotifierProvider(
                    create: (_) => TaskFormProvider()..loadTask(task),
                    child: AddTaskScreen(task: task),
                  ));
                }
              ),
              IconButton(
                icon: Icon(Icons.delete, color: Colors.red),
                onPressed: () => provider.deleteTask(task.id),
              ),
            ]),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(backgroundColor: Colors.deepOrangeAccent,
        child: Icon(Icons.add,color: Colors.white,),
        onPressed: () =>Get.to(() => ChangeNotifierProvider(
          create: (_) => TaskFormProvider()..loadTask(null),
          child: AddTaskScreen(task: null),
        ))
      ),
    );
  }
}