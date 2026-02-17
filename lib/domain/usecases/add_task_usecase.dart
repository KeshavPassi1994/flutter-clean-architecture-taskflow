import '../entities/task.dart';
import '../repositories/task_repository.dart';


/// UseCase responsible for adding a new task.
class AddTaskUseCase {
  final TaskRepository repository;


  AddTaskUseCase(this.repository);


  Future<void> call(Task task) async {
    await repository.addTask(task);
  }
}