import '../entities/task.dart';
import '../repositories/task_repository.dart';


/// UseCase responsible for fetching tasks.
/// Contains business logic orchestration.
class GetTasksUseCase {
  final TaskRepository repository;


  GetTasksUseCase(this.repository);


  Future<List<Task>> call() async {
    return await repository.getTasks();
  }
}