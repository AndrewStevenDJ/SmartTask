import 'package:smart_task_manager/features/tasks/domain/entities/task.dart';

/// Task model - Data layer
/// Handles JSON serialization/deserialization
/// Compatible with JSONPlaceholder API (todos endpoint)
class TaskModel extends Task {
  const TaskModel({
    required super.id,
    required super.title,
    required super.description,
    super.dueDate,
    required super.createdAt,
  });

  /// Create TaskModel from JSON
  /// JSONPlaceholder uses: id, title, completed, userId
  factory TaskModel.fromJson(Map<String, dynamic> json) {
    return TaskModel(
      id: (json['id'] as int).toString(),
      title: json['title'] as String,
      // JSONPlaceholder doesn't have description, use title as fallback
      description: json['description'] as String? ?? json['title'] as String,
      dueDate: json['dueDate'] != null
          ? DateTime.parse(json['dueDate'] as String)
          : null,
      // JSONPlaceholder doesn't have createdAt, use current time
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'] as String)
          : DateTime.now(),
    );
  }

  /// Convert TaskModel to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      if (dueDate != null) 'dueDate': dueDate!.toIso8601String(),
      'createdAt': createdAt.toIso8601String(),
    };
  }

  /// Convert domain Task to TaskModel
  factory TaskModel.fromEntity(Task task) {
    return TaskModel(
      id: task.id,
      title: task.title,
      description: task.description,
      dueDate: task.dueDate,
      createdAt: task.createdAt,
    );
  }

  /// Convert TaskModel to domain Task
  Task toEntity() {
    return Task(
      id: id,
      title: title,
      description: description,
      dueDate: dueDate,
      createdAt: createdAt,
    );
  }
}
