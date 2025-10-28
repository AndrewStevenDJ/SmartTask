/// Task entity - Domain model (business logic)
/// This represents the core business concept of a Task
class Task {
  const Task({
    this.id,
    required this.title,
    required this.description,
    this.completed = false,
  });

  final int? id;
  final String title;
  final String description;
  final bool completed;
  
  /// Display title with fallback
  String get displayTitle => title.isEmpty ? 'Sin título' : title;
  
  /// Display description with fallback
  String get displayDescription => description.isEmpty ? 'Sin descripción' : description;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Task &&
        other.id == id &&
        other.title == title &&
        other.description == description &&
        other.completed == completed;
  }

  @override
  int get hashCode => Object.hash(id, title, description, completed);

  Task copyWith({
    int? id,
    String? title,
    String? description,
    bool? completed,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      completed: completed ?? this.completed,
    );
  }
}

