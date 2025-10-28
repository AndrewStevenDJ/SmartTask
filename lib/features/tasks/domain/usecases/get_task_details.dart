import 'package:smart_task_manager/features/tasks/domain/entities/task.dart';
import 'package:smart_task_manager/features/tasks/domain/repositories/tasks_repository.dart';

/// Use case for getting task details
/// Encapsulates the business logic for retrieving a task
class GetTaskDetails {
  GetTaskDetails(this._repository);

  final TasksRepository _repository;

  /// Execute the use case
  Future<Task> call(int taskId) {
    // Here you could add validation logic
    if (taskId <= 0) {
      throw Exception('Task ID must be positive');
    }

    return _repository.getTaskDetails(taskId);
  }
}
