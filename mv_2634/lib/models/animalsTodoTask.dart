class AnimalsTodoTask {
  final String title;
  final DateTime dueDate;
  final bool isCompleted;

  AnimalsTodoTask({
    required this.title,
    required this.dueDate,
    this.isCompleted = false,
  });

  AnimalsTodoTask copyWith({
    String? title,
    DateTime? dueDate,
    bool? isCompleted,
  }) {
    return AnimalsTodoTask(
      title: title ?? this.title,
      dueDate: dueDate ?? this.dueDate,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }

  factory AnimalsTodoTask.fromMap(Map<String, dynamic> map) {
    return AnimalsTodoTask(
      title: map['title'] as String,
      dueDate: DateTime.parse(map['dueDate'] as String),
      isCompleted: (map['isCompleted'] as int) == 1,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'dueDate': dueDate.toIso8601String(),
      'isCompleted': isCompleted ? 1 : 0,
    };
  }
}