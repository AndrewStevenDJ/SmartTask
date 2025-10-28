import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smart_task_manager/core/network/dio_client.dart';
import 'package:smart_task_manager/features/tasks/data/datasources/tasks_remote_datasource.dart';
import 'package:smart_task_manager/features/tasks/data/repositories/tasks_repository_impl.dart';
import 'package:smart_task_manager/features/tasks/domain/entities/task.dart';
import 'package:smart_task_manager/features/tasks/domain/repositories/tasks_repository.dart';

// Provider for DioClient (singleton)
final dioClientProvider = Provider<DioClient>((ref) {
  return DioClient();
});

// Provider for TasksRemoteDataSource
final tasksRemoteDataSourceProvider = Provider<TasksRemoteDataSource>((ref) {
  final dioClient = ref.watch(dioClientProvider);
  return TasksRemoteDataSource(dioClient);
});

// Provider for TasksRepository
final tasksRepositoryProvider = Provider<TasksRepository>((ref) {
  final remoteDataSource = ref.watch(tasksRemoteDataSourceProvider);
  return TasksRepositoryImpl(remoteDataSource);
});

// State for tasks list
class TasksState {
  TasksState({
    this.tasks = const [],
    this.isLoading = false,
    this.error,
  });

  final List<Task> tasks;
  final bool isLoading;
  final String? error;

  TasksState copyWith({
    List<Task>? tasks,
    bool? isLoading,
    String? error,
  }) {
    return TasksState(
      tasks: tasks ?? this.tasks,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

// Notifier for managing tasks
class TasksNotifier extends Notifier<TasksState> {
  @override
  TasksState build() {
    return TasksState();
  }

  TasksRepository get _repository => ref.read(tasksRepositoryProvider);

  // Create a new task
  Future<void> createTask(String title, String description) async {
    state = state.copyWith(isLoading: true, error: null);
    
    try {
      final task = Task(
        title: title,
        description: description,
      );
      
      final createdTask = await _repository.createTask(task);
      
      // Add the new task to the list
      state = state.copyWith(
        tasks: [...state.tasks, createdTask],
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
      rethrow; // Re-throw to handle in UI
    }
  }

  // Get task details by ID
  Future<Task> getTaskDetails(int taskId) async {
    state = state.copyWith(isLoading: true, error: null);
    
    try {
      final task = await _repository.getTaskDetails(taskId);
      state = state.copyWith(isLoading: false);
      return task;
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
      rethrow;
    }
  }

  // Get all tasks
  Future<void> getAllTasks() async {
    state = state.copyWith(isLoading: true, error: null);
    
    try {
      final tasks = await _repository.getAllTasks();
      state = state.copyWith(
        tasks: tasks,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }
}

// Provider for TasksNotifier
final tasksProvider = NotifierProvider<TasksNotifier, TasksState>(() {
  return TasksNotifier();
});


