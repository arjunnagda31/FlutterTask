// Full Flutter Task Manager Sample using Provider + SharedPreferences
// Screens: TaskListScreen, AddTaskScreen, EditTaskScreen
// Save this file as lib/main.dart and run

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:task_sample/provider/task_form_provider.dart';
import 'package:task_sample/provider/task_provider.dart';
import 'package:task_sample/ui/task_list_screen.dart';

void main() {

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => TaskProvider()..loadTasks()),
        ChangeNotifierProvider(create: (_) => TaskFormProvider()),
      ],
      child:  MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      home: MaterialApp(
        debugShowMaterialGrid: false,
        debugShowCheckedModeBanner: false,
        title: 'Task Manager',
        theme: ThemeData(primarySwatch: Colors.indigo),
        home: TaskListScreen(),
      ),
    );
  }
}






