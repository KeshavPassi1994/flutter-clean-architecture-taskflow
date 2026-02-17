import '../../models/task_model.dart';


/// Simulated local datasource (can be replaced with Hive/SQLite).
class TaskLocalDataSource {
  final List<TaskModel> _cache = [];


  Future<List<TaskModel>> getTasks() async {
    return _cache;
  }


  Future<void> addTask(TaskModel task) async {
    _cache.add(task);
  }
}