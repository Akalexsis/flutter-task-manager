class Task {
  final String? id;
  final String title;
  final bool isCompleted;
  final List<Map<String, dynamic>> subtasks;
  final DateTime createdAt;

  Task({
    this.id,
    required this.title,
    this.isCompleted = false,
    this.subtasks = const [],
    required this.createdAt,
  });

  // convert object to record
  Map<String, dynamic> toMap() => {
    'id': id,
    'title': title,
    'isCompleted': isCompleted,
    'subtasks': subtasks,
    'createdAt': createdAt.toIso8601String(),
  };

  // convert record to useable object
  factory Task.fromMap(String id, Map<String, dynamic> data) => Task(
    id: id,
    title: data['title'] ?? '',             // null-safe fallback
    isCompleted: data['isCompleted'] ?? false,
    subtasks: List<Map<String, dynamic>>.from(data['subtasks'] ?? []),
    createdAt: DateTime.tryParse(data['createdAt'] ?? '') ?? DateTime.now(),
  );

  // used to update each specific field
  Task copyWith({String? title, bool? isCompleted, List<Map<String, dynamic>>? subtasks}) =>
    Task(
      id: id,
      title: title ?? this.title,
      isCompleted: isCompleted ?? this.isCompleted,
      subtasks: subtasks ?? this.subtasks,
      createdAt: createdAt,
    );
}