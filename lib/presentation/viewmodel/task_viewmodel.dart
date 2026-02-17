import 'package:flutter/material.dart';
import '../../domain/entities/task.dart';
import '../../domain/usecases/add_task_usecase.dart';
import '../../domain/usecases/get_tasks_usecase.dart';


/// ViewModel (State Holder)
/// Connects UI with Domain layer.
class TaskViewModel extends ChangeNotifier {
  final GetTasksUseCase getTasksUseCase;
  final AddTaskUseCase addTaskUseCase;


  TaskViewModel({
    required this.getTasksUseCase,
    required this.addTaskUseCase,
  });


  List<Task> tasks = [];


  Future<void> loadTasks() async {
    tasks = await getTasksUseCase();
    notifyListeners();
  }


  Future<void> addTask(String title) async {
    final newTask = Task(
      id: DateTime.now().millisecondsSinceEpoch,
      title: title,
      isCompleted: false,
    );


    await addTaskUseCase(newTask);
    await loadTasks();
  }
}