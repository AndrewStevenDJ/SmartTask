import 'package:smart_task_manager/features/tasks/domain/entities/task.dart';

/// Repository interface (contract) for task operations
/// This defines WHAT operations are available, not HOW they're implemented
abstract class TasksRepository {
  /// Create a new task
  Future<Task> createTask(Task task);

  /// Get task details by ID
  Future<Task> getTaskDetails(int taskId);

  /// Get all tasks
  Future<List<Task>> getAllTasks();
}
