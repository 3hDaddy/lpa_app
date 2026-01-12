class AuditTask {
  final String id;
  final String title;
  final String subtitle;
  final String status; // 'Pending', 'Completed', 'Overdue', 'Upcoming' -> mapped to Korean in UI or logic
  final DateTime? dueDate;

  AuditTask({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.status,
    this.dueDate,
  });

  AuditTask copyWith({
    String? id,
    String? title,
    String? subtitle,
    String? status,
    DateTime? dueDate,
  }) {
    return AuditTask(
      id: id ?? this.id,
      title: title ?? this.title,
      subtitle: subtitle ?? this.subtitle,
      status: status ?? this.status,
      dueDate: dueDate ?? this.dueDate,
    );
  }
}
