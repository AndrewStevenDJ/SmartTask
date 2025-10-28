import 'package:smart_task_manager/core/utils/result.dart';
import 'package:smart_task_manager/features/tasks/domain/entities/task.dart';
import 'package:smart_task_manager/features/tasks/domain/repositories/tasks_repository.dart';

/// Use case for getting task details
/// Encapsulates the business logic for retrieving a task
class GetTaskDetails {
  GetTaskDetails(this._repository);

  final TasksRepository _repository;

  /// Execute the use case
  Future<Result<Task>> call(String taskId) {
    // Here you could add validation logic
    if (taskId.trim().isEmpty) {
      return Future.value(
        Failure(Exception('Task ID cannot be empty')),
      );
    }

    return _repository.getTaskById(taskId);
  }
}
