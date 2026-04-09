// Purpose - get tasks from database and add new ones
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../firebase_options.dart';
import '../service/taskService.dart';
import '../model/taskModel.dart';


class TasksPage extends StatefulWidget {
  const TasksPage({super.key});

  @override
  State<TasksPage> createState() => _TasksPageState();
}

class _TasksPageState extends State<TasksPage> {
    final TaskService _taskSerivce = TaskService();

    // add task button
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Tasks", style: TextStyle( fontSize: 24 )),
        backgroundColor: Colors.deepPurple,
      ),
      body: Center(
        child: Column(
          children: [
                // render each task


                Text('Tasks'),
          ],
        ),
      ),
    );
  }
}
