import '../../domain/entities/task.dart';
import '../../domain/repositories/task_repository.dart';
import '../datasource/local/task_local_datasource.dart';
import '../models/task_model.dart';


/// Repository implementation.
/// Converts Models ↔ Entities and communicates with datasource.
class TaskRepositoryImpl implements TaskRepository {
  final TaskLocalDataSource localDataSource;


  TaskRepositoryImpl(this.localDataSource);


  @override
  Future<List<Task>> getTasks() async {
    return await localDataSource.getTasks();
  }


  @override
  Future<void> addTask(Task task) async {
    final model = TaskModel(
      id: task.id,
      title: task.title,
      isCompleted: task.isCompleted,
    );


    await localDataSource.addTask(model);
  }
}