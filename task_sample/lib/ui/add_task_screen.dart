import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:provider/provider.dart';
import 'package:task_sample/provider/task_provider.dart';
import '../model/task.dart';
import '../provider/task_form_provider.dart';

class AddTaskScreen extends StatelessWidget {
  final Task? task;
  final _formKey = GlobalKey<FormState>();

  AddTaskScreen({required this.task});

  @override
  Widget build(BuildContext context) {
    final form = Provider.of<TaskFormProvider>(context);
    final provider = Provider.of<TaskProvider>(context, listen: false);
    final isEdit = task != null;
    // if (task == null) {
    //   form.resetForm();
    // } else {
    //   // ✅ Set values only once when editing
    //   form.setTitle(task!.title );
    //   form.setDescription(task!.description);
    //   form.setDueDate(task!.dueDate);
    // }
    return Scaffold(
      appBar: AppBar(title: Text(isEdit ? 'Edit Task' : 'Add Task')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [

              TextFormField(
                initialValue: form.title,
                decoration: InputDecoration(labelText: 'Title', border: OutlineInputBorder()),
                onChanged: form.setTitle,
                validator: (v) => v!.isEmpty ? 'Required' : null,
              ),
              SizedBox(height: 16),

              TextFormField(
                initialValue: form.description,
                maxLines: 3,
                decoration: InputDecoration(labelText: 'Description', border: OutlineInputBorder()),
                onChanged: form.setDescription,
              ),
              SizedBox(height: 16),

              Row(
                children: [
                  Expanded(child: Text(form.dueDate == null ? 'Pick Date' : form.dueDate!.toString().split(' ')[0])),
                  ElevatedButton(
                    onPressed: () async {
                      final picked = await showDatePicker(
                        context: context,
                        initialDate: form.dueDate ?? DateTime.now(),
                        firstDate: DateTime(2000),
                        lastDate: DateTime(2100),
                      );
                      form.setDueDate(picked);
                    },
                    child: Text('Select'),
                  ),
                ],
              ),
              SizedBox(height: 24),

              ElevatedButton(
                style: ElevatedButton.styleFrom(minimumSize: Size(double.infinity, 48)),
                child: Text(isEdit ? 'Update Task' : 'Add Task'),
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    if (isEdit) {
                      provider.updateTask(task!.id, form.title, form.description, form.dueDate);
                    } else {
                      provider.addTask(form.title, form.description, form.dueDate);
                    }
                    Get.back();
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
