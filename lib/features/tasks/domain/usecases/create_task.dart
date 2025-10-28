import 'package:smart_task_manager/features/tasks/domain/entities/task.dart';
import 'package:smart_task_manager/features/tasks/domain/repositories/tasks_repository.dart';

/// Use case for creating a new task
/// Encapsulates the business logic for task creation
class CreateTask {
  CreateTask(this._repository);

  final TasksRepository _repository;

  /// Execute the use case
  Future<Task> call(Task task) {
    // Here you could add validation logic before calling the repository
    if (task.title.trim().isEmpty) {
      throw Exception('Title cannot be empty');
    }

    return _repository.createTask(task);
  }
}
