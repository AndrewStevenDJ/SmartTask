/// Task entity - Domain model (business logic)
/// This represents the core business concept of a Task
class Task {
  const Task({
    required this.id,
    required this.title,
    required this.description,
    this.dueDate,
    required this.createdAt,
  });

  final String id;
  final String title;
  final String description;
  final DateTime? dueDate;
  final DateTime createdAt;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Task &&
        other.id == id &&
        other.title == title &&
        other.description == description &&
        other.dueDate == dueDate &&
        other.createdAt == createdAt;
  }

  @override
  int get hashCode => Object.hash(id, title, description, dueDate, createdAt);
}
