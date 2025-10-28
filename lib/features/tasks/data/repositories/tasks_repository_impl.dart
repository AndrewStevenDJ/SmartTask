import 'package:smart_task_manager/core/utils/result.dart';
import 'package:smart_task_manager/features/tasks/data/datasources/tasks_remote_datasource.dart';
import 'package:smart_task_manager/features/tasks/domain/entities/task.dart';
import 'package:smart_task_manager/features/tasks/domain/repositories/tasks_repository.dart';

/// Implementation of TasksRepository
/// Coordinates between data sources and domain layer
class TasksRepositoryImpl implements TasksRepository {
  TasksRepositoryImpl(this._remoteDataSource);

  final TasksRemoteDataSource _remoteDataSource;

  @override
  Future<Result<Task>> createTask({
    required String title,
    required String description,
    DateTime? dueDate,
  }) async {
    try {
      final taskModel = await _remoteDataSource.createTask(
        title: title,
        description: description,
        dueDate: dueDate,
      );
      return Success(taskModel.toEntity());
    } on Exception catch (e, stackTrace) {
      return Failure(e, stackTrace);
    }
  }

  @override
  Future<Result<Task>> getTaskById(String id) async {
    try {
      final taskModel = await _remoteDataSource.getTaskById(id);
      return Success(taskModel.toEntity());
    } on Exception catch (e, stackTrace) {
      return Failure(e, stackTrace);
    }
  }
}
