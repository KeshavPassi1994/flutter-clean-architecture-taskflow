/// Domain Entity
/// Represents the core business object.
/// This layer must NOT depend on Flutter or external packages.
class Task {
  final int id;
  final String title;
  final bool isCompleted;


  Task({
    required this.id,
    required this.title,
    required this.isCompleted,
  });
}