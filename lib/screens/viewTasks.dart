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
    // establish connection with task service
    final TaskService _taskService = TaskService();

    final TextEditingController _taskController = TextEditingController();
    List<Task> _tasks = [];

    String error = '';

    @override
    void dispose() {
        _taskController.dispose(); 
        super.dispose();
    }

    // add new task
    void _addTask() {
        // remove whitespace
        final title = _taskController.text.trim();

        if (title.isEmpty) setState(() { error = 'Please enter a title for your note'; });

        // if form is good, submit
        setState(() {
            _taskService.addTask(
                Task(
                    id: DateTime.now().millisecondsSinceEpoch.toString(),
                    title: title,
                    createdAt: DateTime.now(),
                )
            );
            _taskController.clear();
        });
    }

    @override
    Widget build(BuildContext context) {
        return Scaffold(
        appBar: AppBar(
            title: const Text('Task Manager', style: TextStyle( color: Colors.white )),
            backgroundColor: Colors.deepPurple,
        ),
        body: Column(
            children: [
            // ── Input row ──────────────────────────────────────────
            Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                    children: [
                        Expanded(child: 
                            TextField(
                                controller: _taskController,
                                decoration: const InputDecoration(
                                    hintText: 'New task name...',
                                    border: OutlineInputBorder(),
                                    prefix: Icon(Icons.email_rounded),
                                ),
                            )
                        ),
                        const SizedBox(width: 8),
                        ElevatedButton(
                            onPressed: () { _addTask(); }, 
                            style: ElevatedButton.styleFrom( backgroundColor: Colors.deepPurple ),
                            child: const Text('Add', style: TextStyle( fontSize: 18, color: Colors.white ))
                        ),
                    ]
                ),
            ),

            // render all tasks
            Expanded(
                child: ListView.builder(
                itemCount: _tasks.length,
                itemBuilder: (context, index) => ListTile(
                    title: Text(_tasks[index].title),
                ),
                ),
            ),
            ],
            ),
        );
    }
}