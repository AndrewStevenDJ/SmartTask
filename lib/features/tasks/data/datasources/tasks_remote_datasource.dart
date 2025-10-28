import 'package:smart_task_manager/core/constants/api_constants.dart';
import 'package:smart_task_manager/core/network/dio_client.dart';
import 'package:smart_task_manager/core/network/network_exceptions.dart';
import 'package:smart_task_manager/features/tasks/data/models/task_model.dart';

/// Remote data source for task operations
/// Handles all HTTP requests related to tasks
class TasksRemoteDataSource {
  TasksRemoteDataSource(this._dioClient);

  final DioClient _dioClient;

  /// Create a new task via POST request
  Future<TaskModel> createTask({
    required String title,
    required String description,
    DateTime? dueDate,
  }) async {
    try {
      final requestData = {
        'title': title,
        'description': description,
        if (dueDate != null) 'dueDate': dueDate.toIso8601String(),
      };

      final response = await _dioClient.post(
        ApiConstants.tasks,
        data: requestData,
      );

      if (response.statusCode == 201 || response.statusCode == 200) {
        final data = response.data as Map<String, dynamic>;
        return TaskModel.fromJson(data);
      } else {
        throw NetworkException('Failed to create task');
      }
    } catch (e) {
      if (e is NetworkException) rethrow;
      throw NetworkException('Unexpected error: $e');
    }
  }

  /// Get task details by ID via GET request
  Future<TaskModel> getTaskById(String id) async {
    try {
      final response = await _dioClient.get(
        ApiConstants.taskById(id),
      );

      if (response.statusCode == 200) {
        final data = response.data as Map<String, dynamic>;
        return TaskModel.fromJson(data);
      } else {
        throw NetworkException('Failed to fetch task');
      }
    } catch (e) {
      if (e is NetworkException) rethrow;
      throw NetworkException('Unexpected error: $e');
    }
  }
}
