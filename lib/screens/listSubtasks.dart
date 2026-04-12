// Purpose - get tasks from database and add new ones
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../firebase_options.dart';
import '../service/taskService.dart';
import '../model/taskModel.dart';
import './addTasks.dart';


class ListSubtasks extends StatefulWidget {
    // get list of subtasks from parent task
    final Task currTask;
    const ListSubtasks({super.key, required this.currTask});

    @override
    State<ListSubtasks> createState() => _ListSubtasksState();
}

class _ListSubtasksState extends State<ListSubtasks> {
    // establish connection with task service
    final TaskService _taskService = TaskService();

    late Task currTask;

    // initialize list of subtasks
    @override
    void initState() {
        currTask = widget.currTask;
        super.initState();
    }

    @override
    Widget build(BuildContext context) {
        return Scaffold(
        body: Column(
            children: [
            ListView.builder(
                itemCount: currTask.subtasks.length,
                shrinkWrap: true,
                itemBuilder: (context, index) {
                
                final subtask = currTask.subtasks[index];

                return ListTile(
                    title: Text(
                        subtask,
                        // style: TextStyle( decoration: task.isCompleted ? TextDecoration.lineThrough : null, ),
                    ),
                    // leading: Checkbox(
                    //     value: task.isCompleted,
                    //     onChanged: () { },
                    // ),
                    trailing: IconButton(
                        icon: const Icon(Icons.delete_outline),
                        onPressed: () { },
                    ),
                );
                })
            ]
        )
        // StreamBuilder<QuerySnapshot>(
        //     stream: FirebaseFirestore.instance.collection('tasks').orderBy('createdAt').snapshots(),
        //     builder: (context, snapshot) {
        //         // State 1: Still connecting to Firestore
        //         if (snapshot.connectionState == ConnectionState.waiting) {
        //             return const Center(child: CircularProgressIndicator());
        //         }
        //         // State 2: Stream returned an error
        //         if (snapshot.hasError) {
        //             return Center(child: Text('Error: ${snapshot.error}'));
        //         }
        //         // State 3: Data arrived
        //         final docs = snapshot.data?.docs ?? [];
                
        //         // State 4: Collection is empty
        //         if (docs.isEmpty) {
        //             return const Center(child: Text('No tasks yet. Add one above!'));
        //         }

                
                  
           
        );
    }
}