import 'package:json_annotation/json_annotation.dart';
import 'package:smart_task_manager/features/tasks/domain/entities/task.dart';

part 'task_model.g.dart';

@JsonSerializable()
class TaskModel {
  final int? id;
  @JsonKey(name: 'userId')
  final int? userId;
  final String? title;
  @JsonKey(name: 'body')
  final String? description;
  @JsonKey(defaultValue: false)
  final bool completed;

  const TaskModel({
    this.title,
    this.description,
    this.id,
    this.userId,
    this.completed = false,
  });

  factory TaskModel.fromJson(Map<String, dynamic> json) =>
      _$TaskModelFromJson(json);

  Map<String, dynamic> toJson() => _$TaskModelToJson(this);

  /// Convert domain Task to TaskModel
  factory TaskModel.fromEntity(Task task) {
    return TaskModel(
      title: task.title,
      description: task.description,
      id: task.id,
      completed: task.completed,
    );
  }

  /// Convert TaskModel to domain Task
  Task toEntity() {
    return Task(
      id: id,
      title: title ?? '',
      description: description ?? '',
      completed: completed,
    );
  }
}



