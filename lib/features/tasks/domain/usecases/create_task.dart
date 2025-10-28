import 'package:smart_task_manager/core/utils/result.dart';
import 'package:smart_task_manager/features/tasks/domain/entities/task.dart';
import 'package:smart_task_manager/features/tasks/domain/repositories/tasks_repository.dart';

/// Use case for creating a new task
/// Encapsulates the business logic for task creation
class CreateTask {
  CreateTask(this._repository);

  final TasksRepository _repository;

  /// Execute the use case
  Future<Result<Task>> call({
    required String title,
    required String description,
    DateTime? dueDate,
  }) {
    // Here you could add validation logic before calling the repository
    if (title.trim().isEmpty) {
      return Future.value(
        Failure(Exception('Title cannot be empty')),
      );
    }

    return _repository.createTask(
      title: title,
      description: description,
      dueDate: dueDate,
    );
  }
}
