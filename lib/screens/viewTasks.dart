// Purpose - get tasks from database and add new ones
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../firebase_options.dart';
import '../service/taskService.dart';
import '../model/taskModel.dart';
import './addTasks.dart';


class ViewTasksPage extends StatefulWidget {
  const ViewTasksPage({super.key});

  @override
  State<ViewTasksPage> createState() => _ViewTasksPageState();
}

class _ViewTasksPageState extends State<ViewTasksPage> {
    // establish connection with task service
    final TaskService _taskService = TaskService();

    void toggleTask(Task task) {
        Task updatedTask = task.copyWith( isCompleted: !task.isCompleted);
        _taskService.updateTask(updatedTask);
    }

    void deleteTask(Task task) {
        String name = task.title;
        _taskService.deleteTask(task.id);

        ScaffoldMessenger.of(context).showSnackBar( SnackBar(content: Text("Deleted task ${name}") ), );
    }

    @override
    Widget build(BuildContext context) {
        return Scaffold(
        appBar: AppBar(
            title: const Text('Task Manager', style: TextStyle( color: Colors.white )),
            backgroundColor: Colors.deepPurple,
        ),
        body: StreamBuilder<QuerySnapshot>(
            stream: FirebaseFirestore.instance.collection('tasks').orderBy('createdAt').snapshots(),
            builder: (context, snapshot) {
                // State 1: Still connecting to Firestore
                if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                }
                // State 2: Stream returned an error
                if (snapshot.hasError) {
                    return Center(child: Text('Error: ${snapshot.error}'));
                }
                // State 3: Data arrived
                final docs = snapshot.data?.docs ?? [];
                
                // State 4: Collection is empty
                if (docs.isEmpty) {
                    return const Center(child: Text('No tasks yet. Add one above!'));
                }

                // return list of items if everything goes correctly
                return ListView.builder(
                    itemCount: docs.length,
                    itemBuilder: (context, index) {
                    
                    // convert returned task to object flutter can use
                    final task = Task.fromMap(
                        docs[index].id,
                        docs[index].data() as Map<String, dynamic>,
                    );

                    return ListTile(
                        title: Text(
                            task.title,
                            style: TextStyle( decoration: task.isCompleted ? TextDecoration.lineThrough : null, ),
                        ),
                        leading: Checkbox(
                            value: task.isCompleted,
                            onChanged: (_) => toggleTask(task),
                        ),
                        trailing: IconButton(
                            icon: const Icon(Icons.delete_outline),
                            onPressed: () => deleteTask(task),
                        ),
                        );
                    }
                );
            }
        ),
        floatingActionButton: FloatingActionButton(
            child: Icon(Icons.add),
            onPressed: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => AddTasksPage(),
                    ),
                );
            }
        ),
    );
}
}