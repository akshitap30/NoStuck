class Goal {
  final String id;
  final String title;
  final DateTime? dueDate;
  bool isDone;
  bool isSkipped;
  DateTime lastTouched;

  Goal({
    required this.id,
    required this.title,
    this.dueDate,
    this.isDone = false,
    this.isSkipped = false,
    DateTime? lastTouched,
  }) : lastTouched = lastTouched ?? DateTime.now();

  int get daysSinceLastTouched =>
      DateTime.now().difference(lastTouched).inDays;
}
