import '../entities/task.dart';


/// Abstract repository contract.
/// Domain layer defines WHAT operations are required
/// without knowing HOW data is fetched.
abstract class TaskRepository {
  Future<List<Task>> getTasks();
  Future<void> addTask(Task task);
}