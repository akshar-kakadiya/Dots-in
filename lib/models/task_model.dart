class TaskModel {
  final String id;
  final String title;
  final String subtitle;
  final String description;
  final String time;
  final DateTime date;
  final String priority;
  final Duration duration;
  final String location;
  final bool isRescheduled;
  final bool isSelected;
  final bool isDeclined;
  final List<String> tags;

  TaskModel({
    required this.id,
    required this.title,
    required this.subtitle,
    this.description = '',
    required this.time,
    required this.date,
    this.priority = 'Medium',
    this.duration = const Duration(minutes: 45),
    this.location = '',
    this.isRescheduled = false,
    this.isSelected = false,
    this.isDeclined = false,
    this.tags = const [],
  });

  TaskModel copyWith({
    String? id,
    String? title,
    String? subtitle,
    String? description,
    String? time,
    DateTime? date,
    String? priority,
    Duration? duration,
    String? location,
    bool? isRescheduled,
    bool? isSelected,
    bool? isDeclined,
    List<String>? tags,
  }) {
    return TaskModel(
      id: id ?? this.id,
      title: title ?? this.title,
      subtitle: subtitle ?? this.subtitle,
      description: description ?? this.description,
      time: time ?? this.time,
      date: date ?? this.date,
      priority: priority ?? this.priority,
      duration: duration ?? this.duration,
      location: location ?? this.location,
      isRescheduled: isRescheduled ?? this.isRescheduled,
      isSelected: isSelected ?? this.isSelected,
      isDeclined: isDeclined ?? this.isDeclined,
      tags: tags ?? this.tags,
    );
  }
}
