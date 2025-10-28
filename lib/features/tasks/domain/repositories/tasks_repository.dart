import 'package:smart_task_manager/core/utils/result.dart';
import 'package:smart_task_manager/features/tasks/domain/entities/task.dart';

/// Repository interface (contract) for task operations
/// This defines WHAT operations are available, not HOW they're implemented
abstract class TasksRepository {
  /// Create a new task
  Future<Result<Task>> createTask({
    required String title,
    required String description,
    DateTime? dueDate,
  });

  /// Get task details by ID
  Future<Result<Task>> getTaskById(String id);
}
