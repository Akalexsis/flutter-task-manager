import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../firebase_options.dart';
import '../model/taskModel.dart';

class TaskService{
    // perform CRUD operations on tasks document
    final CollectionReference _tasks = FirebaseFirestore.instance.collection('tasks');

    // structure Task object and pass to database
    Future<void> addTask(Task task) async {
        await _tasks.add(task.toMap());
    }

    // method to update a task
    Future<void> updateTask(Task task) async {
        await _tasks.doc(task.id).update(task.toMap());
    }

    // Permanently delete a task
    Future<void> deleteTask(String? taskId) async {
        await _tasks.doc(taskId).delete();
    }
}