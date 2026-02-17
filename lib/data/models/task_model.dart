import '../../domain/entities/task.dart';


/// Data Model
/// Extends Entity to allow JSON parsing.
class TaskModel extends Task {
  TaskModel({
    required super.id,
    required super.title,
    required super.isCompleted,
  });


  factory TaskModel.fromJson(Map<String, dynamic> json) {
    return TaskModel(
      id: json['id'],
      title: json['title'],
      isCompleted: json['completed'],
    );
  }


  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'completed': isCompleted,
    };
  }
}