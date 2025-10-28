import 'package:smart_task_manager/core/network/dio_client.dart';
import 'package:smart_task_manager/features/tasks/data/models/task_model.dart';

/// Remote data source for task operations
/// Handles all HTTP requests related to tasks
class TasksRemoteDataSource {
  TasksRemoteDataSource(this._dioClient);

  final DioClient _dioClient;

  // POST: Create a new task
  Future<TaskModel> createTask(TaskModel task) async {
    final response = await _dioClient.post(
      '/posts', // JSONPlaceholder endpoint
      data: task.toJson(),
    );
    return TaskModel.fromJson(response.data as Map<String, dynamic>);
  }
  
  // GET: Fetch task details
  Future<TaskModel> getTaskDetails(int taskId) async {
    final response = await _dioClient.get('/posts/$taskId');
    return TaskModel.fromJson(response.data as Map<String, dynamic>);
  }
  
  // GET: Fetch all tasks
  Future<List<TaskModel>> getAllTasks() async {
    final response = await _dioClient.get('/posts');
    final data = response.data;
    
    if (data is! List) {
      throw Exception('Expected List but got ${data.runtimeType}');
    }
    
    return (data as List<dynamic>)
        .map((json) {
          if (json is! Map<String, dynamic>) {
            throw Exception('Expected Map but got ${json.runtimeType}');
          }
          return TaskModel.fromJson(json);
        })
        .toList();
  }
}

